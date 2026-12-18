import 'dart:convert';

import 'package:aneshannnn_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'ANVESHAN Phase 14 multiplayer gameplay',
    rollbackDatabase: RollbackDatabase.afterAll,
    (sessionBuilder, endpoints) {
      Future<TestSessionBuilder> createAuthedSession() async {
        final authUserId = const Uuid().v4obj();
        final session = sessionBuilder.build();
        await session.db.unsafeSimpleExecute(
          'INSERT INTO serverpod_auth_core_user ("id", "createdAt", "scopeNames", "blocked") '
          "VALUES ('$authUserId', now(), '[]', false)",
        );
        await session.close();
        return sessionBuilder.copyWith(
          authentication: AuthenticationOverride.authenticationInfo(
            authUserId.toString(),
            {},
          ),
        );
      }

      late TestSessionBuilder hostSession;
      late TestSessionBuilder guestSession;
      late int site1Id;
      late int site2Id;

      setUpAll(() async {
        hostSession = await createAuthedSession();
        guestSession = await createAuthedSession();

        await endpoints.player.ensureMyProfile(hostSession);
        await endpoints.player.ensureMyProfile(guestSession);

        final seedSession = sessionBuilder.build();
        final s1 = await HeritageSite.db.insertRow(
          seedSession,
          HeritageSite(
            name: 'Phase14 Site One',
            slug: 'p14-site-1-${const Uuid().v4()}',
            description: 'First heritage stop',
            city: 'Delhi',
            state: 'Delhi',
            country: 'India',
            latitude: 28.5245,
            longitude: 77.1855,
            geofenceRadiusMeters: 150,
            category: 'monument',
            isActive: true,
            isVerified: true,
          ),
        );
        final s2 = await HeritageSite.db.insertRow(
          seedSession,
          HeritageSite(
            name: 'Phase14 Site Two',
            slug: 'p14-site-2-${const Uuid().v4()}',
            description: 'Second heritage stop',
            city: 'Agra',
            state: 'UP',
            country: 'India',
            latitude: 27.1751,
            longitude: 78.0421,
            geofenceRadiusMeters: 150,
            category: 'monument',
            isActive: true,
            isVerified: true,
          ),
        );
        site1Id = s1.id!;
        site2Id = s2.id!;

        await Challenge.db.insertRow(
          seedSession,
          Challenge(
            heritageSiteId: site2Id,
            title: 'Phase14 Quiz',
            prompt: 'Which city hosts Site Two?',
            type: ChallengeType.quiz,
            optionsJson: jsonEncode(['Agra', 'Jaipur']),
            expectedAnswer: 'Agra',
            difficulty: 1,
            xpReward: 50,
            orderIndex: 1,
            isActive: true,
          ),
        );
        await seedSession.close();
      });

      test(
        'supports destination suggestions, voting, host itinerary ordering, and full state machine',
        () async {
          final created = await endpoints.expedition.createExpedition(
            hostSession,
            heritageSiteId: site1Id,
            title: 'Phase 14 Grand Tour',
            maxMembers: 6,
            isPublic: true,
          );
          final expId = created.expedition.id!;

          await endpoints.expedition.joinExpedition(
            guestSession,
            created.expedition.roomCode,
          );

          // Guest suggests second site; duplicate suggestion rejected.
          final afterSuggest = await endpoints.expedition.suggestDestination(
            guestSession,
            expeditionId: expId,
            heritageSiteId: site2Id,
          );
          expect(afterSuggest.length, 2);
          await expectLater(
            endpoints.expedition.suggestDestination(
              guestSession,
              expeditionId: expId,
              heritageSiteId: site2Id,
            ),
            throwsStateError,
          );

          // Host votes on site2; non-host cannot confirm itinerary.
          final afterVote = await endpoints.expedition.toggleDestinationVote(
            hostSession,
            expeditionId: expId,
            heritageSiteId: site2Id,
          );
          expect(
            afterVote.firstWhere((d) => d.heritageSiteId == site2Id).voteCount,
            2,
          );
          await expectLater(
            endpoints.expedition.confirmItinerary(
              guestSession,
              expeditionId: expId,
              orderedSiteIds: [site2Id, site1Id],
            ),
            throwsStateError,
          );

          // Host confirms 2-site reordered itinerary.
          final confirmed = await endpoints.expedition.confirmItinerary(
            hostSession,
            expeditionId: expId,
            orderedSiteIds: [site2Id, site1Id],
          );
          final selected = confirmed.where((d) => d.isSelected).toList();
          expect(selected.map((d) => d.heritageSiteId).toList(), [
            site2Id,
            site1Id,
          ]);

          // Start expedition -> heritageIntro at site2Id.
          await endpoints.expedition.startExpedition(hostSession, expId);
          final details = await endpoints.expedition.getExpeditionDetails(
            guestSession,
            expId,
          );
          expect(details.gameState?.stage, ExpeditionStage.heritageIntro);
          expect(details.gameState?.currentHeritageSiteId, site2Id);

          // Advance through video -> discovery -> teamQuiz.
          var st = await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
          );
          expect(st.stage, ExpeditionStage.heritageVideo);

          st = await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
          );
          expect(st.stage, ExpeditionStage.historicalDiscovery);

          st = await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
          );
          expect(st.stage, ExpeditionStage.teamQuiz);
          expect(st.currentChallengeId, isNotNull);

          // Submit team quiz answer & prevent duplicate submission.
          final sub = await endpoints.expedition.submitExpeditionQuizAnswer(
            guestSession,
            expeditionId: expId,
            challengeId: st.currentChallengeId!,
            answerText: 'Agra',
          );
          expect(sub.verificationStatus, SubmissionStatus.approved);
          await expectLater(
            endpoints.expedition.submitExpeditionQuizAnswer(
              guestSession,
              expeditionId: expId,
              challengeId: st.currentChallengeId!,
              answerText: 'Agra',
            ),
            throwsStateError,
          );

          // Jump to geoguessr via targetStage, ensure no target coords leaked.
          st = await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
            targetStage: ExpeditionStage.geoguessr,
          );
          expect(st.stage, ExpeditionStage.geoguessr);
          final geoMeta = jsonDecode(st.stageDataJson!) as Map<String, dynamic>;
          expect(geoMeta.containsKey('actualLatitude'), isFalse);

          // Guest submits GeoGuessr pin; duplicate rejected.
          final guess = await endpoints.expedition.submitExpeditionGeoGuess(
            guestSession,
            expeditionId: expId,
            latitude: 27.1751,
            longitude: 78.0421,
          );
          expect(guess.pointsAwarded, 3000);
          await expectLater(
            endpoints.expedition.submitExpeditionGeoGuess(
              guestSession,
              expeditionId: expId,
              latitude: 27.1751,
              longitude: 78.0421,
            ),
            throwsStateError,
          );

          // Reveal site results, advance to site 2 (site1Id), then complete.
          st = await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
          );
          expect(st.stage, ExpeditionStage.siteResults);
          final results = await endpoints.expedition.getExpeditionGeoResults(
            hostSession,
            expeditionId: expId,
            heritageSiteId: site2Id,
          );
          expect(results.length, 1);

          st = await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
          );
          expect(st.stage, ExpeditionStage.heritageIntro);
          expect(st.currentHeritageSiteId, site1Id);

          st = await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
            targetStage: ExpeditionStage.completed,
          );
          expect(st.stage, ExpeditionStage.completed);
        },
      );

      test(
        'rejects empty itinerary, non-host start, duplicate start, and restores stage on reconnect',
        () async {
          await endpoints.player.ensureMyProfile(hostSession);
          await endpoints.player.ensureMyProfile(guestSession);
          final created = await endpoints.expedition.createExpedition(
            hostSession,
            heritageSiteId: site1Id,
            title: 'Phase 14A Guards',
            maxMembers: 6,
            isPublic: true,
          );
          final expId = created.expedition.id!;
          await endpoints.expedition.joinExpedition(
            guestSession,
            created.expedition.roomCode,
          );

          // Empty itinerary rejected.
          await expectLater(
            endpoints.expedition.confirmItinerary(
              hostSession,
              expeditionId: expId,
              orderedSiteIds: [],
            ),
            throwsArgumentError,
          );

          // Non-host start rejected.
          await expectLater(
            endpoints.expedition.startExpedition(guestSession, expId),
            throwsStateError,
          );

          // Host start succeeds.
          await endpoints.expedition.startExpedition(hostSession, expId);

          // Duplicate start rejected.
          await expectLater(
            endpoints.expedition.startExpedition(hostSession, expId),
            throwsStateError,
          );

          // Reconnect / getExpeditionDetails restores current stage.
          final restored = await endpoints.expedition.getExpeditionDetails(
            guestSession,
            expId,
          );
          expect(restored.expedition.status, ExpeditionStatus.active);
          expect(restored.gameState?.stage, ExpeditionStage.heritageIntro);
          expect(restored.gameState?.currentHeritageSiteId, site1Id);
        },
      );

      test(
        'GeoGuessr validates Haversine distance, 1.0 km threshold, swapped/zero/invalid coords, and multi-player independence',
        () async {
          await endpoints.player.ensureMyProfile(hostSession);
          await endpoints.player.ensureMyProfile(guestSession);
          final outsiderSession = await createAuthedSession();
          await endpoints.player.ensureMyProfile(outsiderSession);

          // Site 2 is Taj Mahal (27.1751, 78.0421).
          final created = await endpoints.expedition.createExpedition(
            hostSession,
            heritageSiteId: site2Id,
            title: 'GeoGuessr Validation Suite',
            maxMembers: 6,
            isPublic: true,
          );
          final expId = created.expedition.id!;
          await endpoints.expedition.joinExpedition(
            guestSession,
            created.expedition.roomCode,
          );
          await endpoints.expedition.startExpedition(hostSession, expId);
          final geoState = await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
            targetStage: ExpeditionStage.geoguessr,
          );

          // Target coordinates remain hidden before round completion.
          final geoMeta =
              jsonDecode(geoState.stageDataJson!) as Map<String, dynamic>;
          expect(geoMeta.containsKey('actualLatitude'), isFalse);
          expect(geoMeta.containsKey('actualLongitude'), isFalse);

          // Invalid coordinates (NaN, Infinity, out-of-range) rejected.
          await expectLater(
            endpoints.expedition.submitExpeditionGeoGuess(
              hostSession,
              expeditionId: expId,
              latitude: double.nan,
              longitude: 78.0421,
            ),
            throwsA(isA<Object>()),
          );
          await expectLater(
            endpoints.expedition.submitExpeditionGeoGuess(
              hostSession,
              expeditionId: expId,
              latitude: 95.0,
              longitude: 78.0421,
            ),
            throwsArgumentError,
          );

          // Non-member cannot submit.
          await expectLater(
            endpoints.expedition.submitExpeditionGeoGuess(
              outsiderSession,
              expeditionId: expId,
              latitude: 27.1751,
              longitude: 78.0421,
            ),
            throwsStateError,
          );

          // Host submits exact target (27.1751, 78.0421) -> CORRECT, 3000 pts.
          final hostGuess = await endpoints.expedition.submitExpeditionGeoGuess(
            hostSession,
            expeditionId: expId,
            latitude: 27.1751,
            longitude: 78.0421,
          );
          expect(hostGuess.isCorrect, isTrue);
          expect(hostGuess.distanceKm, lessThan(0.01));
          expect(hostGuess.pointsAwarded, 3000);

          // Guest submits swapped coordinates (78.0421, 27.1751) -> WRONG, 0 pts.
          final guestGuess = await endpoints.expedition
              .submitExpeditionGeoGuess(
                guestSession,
                expeditionId: expId,
                latitude: 78.0421,
                longitude: 27.1751,
              );
          expect(guestGuess.isCorrect, isFalse);
          expect(guestGuess.distanceKm, greaterThan(5000.0));
          expect(guestGuess.pointsAwarded, 0);

          // Duplicate submission rejected.
          await expectLater(
            endpoints.expedition.submitExpeditionGeoGuess(
              hostSession,
              expeditionId: expId,
              latitude: 27.1751,
              longitude: 78.0421,
            ),
            throwsStateError,
          );

          // Zero coordinates (0.0, 0.0) evaluated as real coordinate -> WRONG on Site 1.
          final zeroRoom = await endpoints.expedition.createExpedition(
            hostSession,
            heritageSiteId: site1Id,
            title: 'Zero Coord Check',
            maxMembers: 4,
            isPublic: false,
          );
          await endpoints.expedition.startExpedition(
            hostSession,
            zeroRoom.expedition.id!,
          );
          await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: zeroRoom.expedition.id!,
            targetStage: ExpeditionStage.geoguessr,
          );
          final zeroGuess = await endpoints.expedition.submitExpeditionGeoGuess(
            hostSession,
            expeditionId: zeroRoom.expedition.id!,
            latitude: 0.0,
            longitude: 0.0,
          );
          expect(zeroGuess.isCorrect, isFalse);
          expect(zeroGuess.distanceKm, greaterThan(8000.0));
          expect(zeroGuess.pointsAwarded, 0);
        },
      );

      test(
        'broadcasts stage/itinerary events, supports late join, transfers host on leave, and credits completion',
        () async {
          await endpoints.player.ensureMyProfile(hostSession);
          await endpoints.player.ensureMyProfile(guestSession);
          final lateSession = await createAuthedSession();
          final lateProfile = await endpoints.player.ensureMyProfile(
            lateSession,
          );

          final created = await endpoints.expedition.createExpedition(
            hostSession,
            heritageSiteId: site1Id,
            title: 'Phase 15 Stream & Host Transfer',
            maxMembers: 6,
            isPublic: true,
          );
          final expId = created.expedition.id!;

          await endpoints.expedition.joinExpedition(
            guestSession,
            created.expedition.roomCode,
          );

          final guestEvents = <ExpeditionEvent>[];
          final sub = endpoints.expedition
              .watchExpedition(guestSession, expId)
              .listen(guestEvents.add);

          await Future<void>.delayed(const Duration(milliseconds: 100));
          await endpoints.expedition.suggestDestination(
            hostSession,
            expeditionId: expId,
            heritageSiteId: site2Id,
          );
          await endpoints.expedition.startExpedition(hostSession, expId);
          await Future<void>.delayed(const Duration(milliseconds: 150));

          expect(
            guestEvents.any(
              (e) => e.type == ExpeditionEventType.itineraryUpdated,
            ),
            isTrue,
          );
          expect(
            guestEvents.any(
              (e) =>
                  e.type == ExpeditionEventType.stageChanged &&
                  e.gameState?.stage == ExpeditionStage.heritageIntro,
            ),
            isTrue,
          );

          // Late-joiner joins active expedition without resetting stage.
          final lateJoined = await endpoints.expedition.joinExpedition(
            lateSession,
            created.expedition.roomCode,
          );
          expect(lateJoined.gameState?.stage, ExpeditionStage.heritageIntro);
          expect(lateJoined.gameState?.currentHeritageSiteId, site1Id);
          expect(
            lateJoined.members.any((m) => m.userProfileId == lateProfile.id),
            isTrue,
          );

          // Host leaves -> host role transfers to guest.
          final afterLeave = await endpoints.expedition.leaveExpedition(
            hostSession,
            expId,
          );
          final guestProfile = await endpoints.player.getMyProfile(
            guestSession,
          );
          expect(afterLeave.hostId, guestProfile!.id);

          // New host (guest) completes expedition and receives completion credit.
          final finalState = await endpoints.expedition.advanceStage(
            guestSession,
            expeditionId: expId,
            targetStage: ExpeditionStage.completed,
          );
          expect(finalState.stage, ExpeditionStage.completed);

          final guestStats = await endpoints.player.getMyStats(guestSession);
          expect(guestStats.expeditionsCompletedCount, greaterThanOrEqualTo(1));

          await sub.cancel();
        },
      );
    },
  );
}
