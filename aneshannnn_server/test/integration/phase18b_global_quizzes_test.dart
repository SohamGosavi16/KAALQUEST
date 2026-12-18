import 'dart:convert';

import 'package:aneshannnn_server/src/generated/protocol.dart';
import 'package:aneshannnn_server/src/services/challenge_seeder.dart';
import 'package:aneshannnn_server/src/services/heritage_seeder.dart';
import 'package:aneshannnn_server/src/services/unesco_quiz_seeder.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'ANVESHAN Phase 18B global UNESCO quizzes and expedition challenges',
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
      late int unescoSiteAId;
      late int unescoSiteBId;
      late int indianSiteId;

      setUpAll(() async {
        hostSession = await createAuthedSession();
        guestSession = await createAuthedSession();

        await endpoints.player.ensureMyProfile(hostSession);
        await endpoints.player.ensureMyProfile(guestSession);

        final seedSession = sessionBuilder.build();
        try {
          await HeritageSeeder.seedVerifiedSites(seedSession);
          await ChallengeSeeder.seedChallenges(seedSession);

          final now = DateTime.now().toUtc();
          final siteA = await HeritageSite.db.insertRow(
            seedSession,
            HeritageSite(
              name: 'Historic Sanctuary of Machu Picchu',
              slug: 'unesco-274-test',
              description:
                  'Machu Picchu stands 2,430 m above sea level, in the middle of a tropical mountain forest, in an extraordinarily beautiful setting.',
              city: 'Cusco Region',
              state: 'Cusco',
              country: 'Peru',
              region: 'Latin America and the Caribbean',
              unescoId: '274',
              unescoCategory: 'Mixed',
              yearInscribed: 1983,
              externalImageUrl:
                  'https://whc.unesco.org/uploads/sites/site_274.jpg',
              isComponent: false,
              category: 'unesco_mixed',
              latitude: -13.1631,
              longitude: -72.5450,
              geofenceRadiusMeters: 500,
              isActive: true,
              createdAt: now,
              updatedAt: now,
            ),
          );
          final siteB = await HeritageSite.db.insertRow(
            seedSession,
            HeritageSite(
              name: 'Petra',
              slug: 'unesco-326-test',
              description:
                  'Inhabited since prehistoric times, this Nabataean caravan-city, situated between the Red Sea and the Dead Sea, was an important crossroads between Arabia, Egypt and Syria-Phoenicia.',
              city: 'Ma\'an',
              state: 'Ma\'an',
              country: 'Jordan',
              region: 'Arab States',
              unescoId: '326',
              unescoCategory: 'Cultural',
              yearInscribed: 1985,
              externalImageUrl:
                  'https://whc.unesco.org/uploads/sites/site_326.jpg',
              isComponent: false,
              category: 'unesco_cultural',
              latitude: 30.3285,
              longitude: 35.4444,
              geofenceRadiusMeters: 500,
              isActive: true,
              createdAt: now,
              updatedAt: now,
            ),
          );
          unescoSiteAId = siteA.id!;
          unescoSiteBId = siteB.id!;

          final indianSite = await HeritageSite.db.findFirstRow(
            seedSession,
            where: (t) => t.slug.equals('qutub-minar'),
          );
          indianSiteId = indianSite!.id!;

          await UnescoQuizSeeder.seedGlobalUnescoChallenges(seedSession);
        } finally {
          await seedSession.close();
        }
      });

      test(
        'UNESCO quiz seeder generates >= 3 site-specific verified challenges + expedition-only challenges idempotently',
        () async {
          final sharedChallenges = await endpoints.challenge
              .getChallengesForSite(
                hostSession,
                unescoSiteAId,
              );
          expect(sharedChallenges.length, greaterThanOrEqualTo(3));

          final allChallenges = await endpoints.challenge.getChallengesForSite(
            hostSession,
            unescoSiteAId,
            includeExpeditionOnly: true,
          );
          expect(
            allChallenges.any((c) => c.mode == 'expedition_only'),
            isTrue,
          );
          // Expected answers and explanations must not leak before submission.
          for (final c in allChallenges) {
            expect(c.expectedAnswer, isNull);
            expect(c.explanation, isNull);
            expect(c.sourceAttribution, isNotNull);
          }

          // Re-running seeder must be idempotent and never create duplicates.
          final seedSession = sessionBuilder.build();
          try {
            final insertedAgain =
                await UnescoQuizSeeder.seedGlobalUnescoChallenges(seedSession);
            expect(insertedAgain, 0);
          } finally {
            await seedSession.close();
          }

          // Existing Indian site challenges remain intact.
          final indianChallenges = await endpoints.challenge
              .getChallengesForSite(
                hostSession,
                indianSiteId,
              );
          expect(indianChallenges.length, greaterThanOrEqualTo(3));
        },
      );

      test(
        'Individual Challenges filtering, explanation reveal, and duplicate XP prevention',
        () async {
          final mixedSites = await endpoints.challenge.getSitesForChallenges(
            hostSession,
            country: 'Peru',
            category: 'Mixed',
            searchQuery: 'Machu Picchu',
            limit: 50,
            offset: 0,
          );
          expect(mixedSites.sites.any((s) => s.id == unescoSiteAId), isTrue);

          final challenges = await endpoints.challenge.getChallengesForSite(
            hostSession,
            unescoSiteAId,
          );
          final first = challenges.first;

          // Read expected answer in test DB to verify correct submission + XP.
          final dbSession = sessionBuilder.build();
          final rawFirst = await Challenge.db.findById(dbSession, first.id!);
          await dbSession.close();
          final expected = rawFirst!.expectedAnswer!;

          final beforeStats = await endpoints.player.getMyStats(hostSession);
          final sub1 = await endpoints.challenge.submitAnswer(
            hostSession,
            challengeId: first.id!,
            answerText: expected,
          );
          expect(sub1.verificationStatus, SubmissionStatus.approved);
          expect(sub1.xpAwarded, first.xpReward);
          expect(sub1.explanation, isNotNull);
          expect(sub1.correctAnswer, expected);
          expect(sub1.sourceAttribution, isNotNull);

          final afterStats = await endpoints.player.getMyStats(hostSession);
          expect(
            afterStats.totalXp - beforeStats.totalXp,
            greaterThanOrEqualTo(first.xpReward),
          );

          // Replaying the same challenge must NOT award duplicate XP.
          final sub2 = await endpoints.challenge.submitAnswer(
            hostSession,
            challengeId: first.id!,
            answerText: expected,
          );
          expect(sub2.verificationStatus, SubmissionStatus.approved);
          expect(sub2.xpAwarded, 0);

          final afterReplayStats = await endpoints.player.getMyStats(
            hostSession,
          );
          expect(afterReplayStats.totalXp, equals(afterStats.totalXp));

          // Completed/uncompleted filter works.
          final completedOnly = await endpoints.challenge.getChallengesForSite(
            hostSession,
            unescoSiteAId,
            completedOnly: true,
          );
          expect(completedOnly.any((c) => c.id == first.id), isTrue);

          final pendingOnly = await endpoints.challenge.getChallengesForSite(
            hostSession,
            unescoSiteAId,
            completedOnly: false,
          );
          expect(pendingOnly.any((c) => c.id == first.id), isFalse);
        },
      );

      test(
        '2-player Multiplayer Expedition with global UNESCO sites, synchronized quiz + explanation reveal, reconnect, and nextSite',
        () async {
          final created = await endpoints.expedition.createExpedition(
            hostSession,
            heritageSiteId: unescoSiteAId,
            title: 'Global Wonders Expedition',
            maxMembers: 6,
            isPublic: true,
          );
          final expId = created.expedition.id!;

          await endpoints.expedition.joinExpedition(
            guestSession,
            created.expedition.roomCode,
          );
          await endpoints.expedition.suggestDestination(
            guestSession,
            expeditionId: expId,
            heritageSiteId: unescoSiteBId,
          );
          await endpoints.expedition.confirmItinerary(
            hostSession,
            expeditionId: expId,
            orderedSiteIds: [unescoSiteAId, unescoSiteBId],
          );
          await endpoints.expedition.startExpedition(hostSession, expId);

          // Advance through intro -> video -> discovery -> teamQuiz
          await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
          );
          await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
          );
          final quizState = await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
          );
          expect(quizState.stage, ExpeditionStage.teamQuiz);
          expect(quizState.currentChallengeId, isNotNull);

          // Fetch actual expected answer from DB for synchronized round 1.
          final dbSession = sessionBuilder.build();
          final roundChallenge = await Challenge.db.findById(
            dbSession,
            quizState.currentChallengeId!,
          );
          await dbSession.close();

          // Guest submits first; host submits second -> reveals answer + explanation.
          final guestSub = await endpoints.expedition
              .submitExpeditionQuizAnswer(
                guestSession,
                expeditionId: expId,
                challengeId: roundChallenge!.id!,
                answerText: roundChallenge.expectedAnswer!,
              );
          expect(guestSub.verificationStatus, SubmissionStatus.approved);

          // Duplicate submission in same expedition must be rejected.
          await expectLater(
            endpoints.expedition.submitExpeditionQuizAnswer(
              guestSession,
              expeditionId: expId,
              challengeId: roundChallenge.id!,
              answerText: roundChallenge.expectedAnswer!,
            ),
            throwsStateError,
          );

          await endpoints.expedition.submitExpeditionQuizAnswer(
            hostSession,
            expeditionId: expId,
            challengeId: roundChallenge.id!,
            answerText: roundChallenge.expectedAnswer!,
          );

          // Reconnect / fetch details restores synchronized stage & explanation.
          final reconnected = await endpoints.expedition.getExpeditionDetails(
            guestSession,
            expId,
          );
          expect(reconnected.gameState?.stage, ExpeditionStage.teamQuiz);
          final stageMap =
              jsonDecode(reconnected.gameState!.stageDataJson!) as Map;
          expect(stageMap['revealed'], isTrue);
          expect(stageMap['correctAnswer'], roundChallenge.expectedAnswer);
          expect(stageMap['explanation'], isNotNull);

          // Jump to geoguessr -> siteResults -> nextSite -> site B heritageIntro
          await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
            targetStage: ExpeditionStage.geoguessr,
          );
          final resultsState = await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
            targetStage: ExpeditionStage.siteResults,
          );
          expect(resultsState.stage, ExpeditionStage.siteResults);
          final resultsMap = jsonDecode(resultsState.stageDataJson!) as Map;
          expect(resultsMap['country'], 'Peru');
          expect(resultsMap['unescoCategory'], 'Mixed');

          final nextSiteState = await endpoints.expedition.advanceStage(
            hostSession,
            expeditionId: expId,
          );
          expect(nextSiteState.stage, ExpeditionStage.heritageIntro);
          expect(nextSiteState.currentHeritageSiteId, unescoSiteBId);
        },
      );

      test(
        'Content coverage report tracks all sites with zero duplicates or invalid questions',
        () async {
          final report = await endpoints.challenge.getContentCoverageReport(
            hostSession,
          );
          expect(report.totalMainSites, greaterThanOrEqualTo(3));
          expect(
            report.sitesWithAtLeastThreeQuizChallenges,
            greaterThanOrEqualTo(2),
          );
          expect(
            report.sitesWithExpeditionContent,
            greaterThanOrEqualTo(2),
          );
          expect(report.duplicateQuestionsCount, equals(0));
          expect(report.invalidQuestionsCount, equals(0));
        },
      );
    },
  );
}
