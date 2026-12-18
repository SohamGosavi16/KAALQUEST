import 'package:aneshannnn_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('ANVESHAN Phase 2 endpoints', (sessionBuilder, endpoints) {
    Future<TestSessionBuilder> createAuthedSession(String tag) async {
      final authUserId = const Uuid().v4obj();
      final session = sessionBuilder.build();
      await session.db.unsafeSimpleExecute(
        'INSERT INTO serverpod_auth_core_user ("id", "createdAt", "scopeNames", "blocked") '
        "VALUES ('$authUserId', now(), '[]', false)",
      );
      return sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          authUserId.toString(),
          {},
        ),
      );
    }

    Future<HeritageSite> seedSite({
      required String slug,
      required String name,
      required double lat,
      required double lon,
      double radius = 150.0,
    }) async {
      final session = sessionBuilder.build();
      return HeritageSite.db.insertRow(
        session,
        HeritageSite(
          name: name,
          slug: slug,
          description: 'Test description for $name',
          city: 'Delhi',
          state: 'Delhi',
          country: 'India',
          latitude: lat,
          longitude: lon,
          geofenceRadiusMeters: radius,
          category: 'monument',
          isActive: true,
          isVerified: true,
        ),
      );
    }

    test('1. Player profile creation, retrieval, update, and stats', () async {
      final alice = await createAuthedSession('alice');

      final created = await endpoints.player.initializeProfile(
        alice,
        username: 'alice_explorer',
        displayName: 'Alice Explorer',
        bio: 'Heritage enthusiast',
        preferredLanguage: 'en',
      );
      expect(created.username, 'alice_explorer');

      final fetched = await endpoints.player.getMyProfile(alice);
      expect(fetched?.id, created.id);

      final updated = await endpoints.player.updateProfile(
        alice,
        displayName: 'Alice The Historian',
      );
      expect(updated.displayName, 'Alice The Historian');

      final stats = await endpoints.player.getMyStats(alice);
      expect(stats.totalXp, 0);
      expect(stats.level, 1);
      expect(stats.rankTitle, 'Novice Explorer');
    });

    test(
      '2. Nearby heritage site discovery returns distance-sorted sites',
      () async {
        final near = await seedSite(
          slug: 'qutub-near',
          name: 'Near Monument',
          lat: 28.5245,
          lon: 77.1855,
        );
        await seedSite(
          slug: 'mid-monument',
          name: 'Mid Monument',
          lat: 28.5345,
          lon: 77.1855,
        );
        await seedSite(
          slug: 'far-monument',
          name: 'Far Monument',
          lat: 28.9000,
          lon: 77.9000,
        );

        final results = await endpoints.heritage.findNearby(
          sessionBuilder,
          latitude: 28.5245,
          longitude: 77.1855,
          radiusMeters: 3000.0,
          limit: 20,
        );
        expect(results.length, 2);
        expect(results.first.site.id, near.id);
        expect(results.first.distanceMeters, lessThan(1.0));
        expect(results[1].distanceMeters, greaterThan(500.0));
      },
    );

    test(
      '3. Historical facts only return verified and published entries',
      () async {
        final site = await seedSite(
          slug: 'fact-site',
          name: 'Fact Site',
          lat: 28.6129,
          lon: 77.2295,
        );
        final session = sessionBuilder.build();
        await HistoricalFact.db.insert(session, [
          HistoricalFact(
            heritageSiteId: site.id!,
            title: 'Verified Fact',
            content: 'Built in 1931.',
            sourceTitle: 'Archaeological Survey of India',
            verificationStatus: VerificationStatus.verified,
            isPublished: true,
          ),
          HistoricalFact(
            heritageSiteId: site.id!,
            title: 'Pending Fact',
            content: 'Unverified rumor.',
            sourceTitle: 'Draft Note',
            verificationStatus: VerificationStatus.pending,
            isPublished: false,
          ),
        ]);

        final facts = await endpoints.heritage.getVerifiedFacts(
          sessionBuilder,
          site.id!,
          limit: 50,
          offset: 0,
        );
        expect(facts.length, 1);
        expect(facts.first.title, 'Verified Fact');
        expect(facts.first.sourceTitle, 'Archaeological Survey of India');
      },
    );

    test(
      '4 & 5. Challenge submission awards XP once and strips answers',
      () async {
        final alice = await createAuthedSession('alice_ch');
        await endpoints.player.initializeProfile(
          alice,
          username: 'alice_ch',
          displayName: 'Alice Ch',
          preferredLanguage: 'en',
        );
        final site = await seedSite(
          slug: 'challenge-site',
          name: 'Challenge Site',
          lat: 28.5245,
          lon: 77.1855,
        );
        final session = sessionBuilder.build();
        final quiz = await Challenge.db.insertRow(
          session,
          Challenge(
            heritageSiteId: site.id!,
            title: 'Builder Quiz',
            prompt: 'Who began the tower?',
            type: ChallengeType.quiz,
            xpReward: 100,
            expectedAnswer: 'Qutb ud-Din Aibak',
          ),
        );
        final gps = await Challenge.db.insertRow(
          session,
          Challenge(
            heritageSiteId: site.id!,
            title: 'Reach the Gate',
            prompt: 'Check in at the gate.',
            type: ChallengeType.gps,
            xpReward: 150,
            targetLatitude: 28.5245,
            targetLongitude: 77.1855,
            targetRadiusMeters: 100.0,
          ),
        );
        final photo = await Challenge.db.insertRow(
          session,
          Challenge(
            heritageSiteId: site.id!,
            title: 'Capture Arch',
            prompt: 'Photograph the main arch.',
            type: ChallengeType.photo,
            xpReward: 80,
          ),
        );

        // Expected answer must be stripped when returned to client.
        final fetched = await endpoints.challenge.getChallengeDetails(
          alice,
          quiz.id!,
        );
        expect(fetched?.expectedAnswer, isNull);

        // Wrong answer gives 0 XP.
        final wrong = await endpoints.challenge.submitAnswer(
          alice,
          challengeId: quiz.id!,
          answerText: 'Wrong Answer',
        );
        expect(wrong.verificationStatus, SubmissionStatus.rejected);
        expect(wrong.xpAwarded, 0);

        // Correct answer awards 100 XP.
        final correct = await endpoints.challenge.submitAnswer(
          alice,
          challengeId: quiz.id!,
          answerText: 'qutb ud-din aibak',
        );
        expect(correct.verificationStatus, SubmissionStatus.approved);
        expect(correct.xpAwarded, 100);

        // Duplicate correct answer awards 0 XP.
        final duplicate = await endpoints.challenge.submitAnswer(
          alice,
          challengeId: quiz.id!,
          answerText: 'Qutb ud-Din Aibak',
        );
        expect(duplicate.verificationStatus, SubmissionStatus.approved);
        expect(duplicate.xpAwarded, 0);

        // GPS within radius awards 150 XP -> total 250 XP -> Level 2.
        final gpsOk = await endpoints.challenge.submitGps(
          alice,
          challengeId: gps.id!,
          latitude: 28.5245,
          longitude: 77.1855,
        );
        expect(gpsOk.verificationStatus, SubmissionStatus.approved);
        expect(gpsOk.xpAwarded, 150);

        // Photo submission stays pending with 0 XP until verified.
        final photoSub = await endpoints.challenge.submitPhoto(
          alice,
          challengeId: photo.id!,
          photoStoragePath: 'submissions/alice/arch_001.jpg',
        );
        expect(photoSub.verificationStatus, SubmissionStatus.pending);
        expect(photoSub.xpAwarded, 0);

        final progress = await endpoints.player.getMyProgress(alice);
        expect(progress.totalXp, 275); // 100 + 150 + 25 First Discovery bonus
        expect(progress.level, 2);
        expect(progress.challengesCompletedCount, 2);
      },
    );

    test(
      '6 & 7. Expedition lifecycle, room codes, duplicates, and auth',
      () async {
        final host = await createAuthedSession('host');
        final member = await createAuthedSession('member');
        final outsider = await createAuthedSession('outsider');

        await endpoints.player.initializeProfile(
          host,
          username: 'host_user',
          displayName: 'Host',
          preferredLanguage: 'en',
        );
        final memberProfile = await endpoints.player.initializeProfile(
          member,
          username: 'member_user',
          displayName: 'Member',
          preferredLanguage: 'en',
        );
        await endpoints.player.initializeProfile(
          outsider,
          username: 'outsider_user',
          displayName: 'Outsider',
          preferredLanguage: 'en',
        );

        final site = await seedSite(
          slug: 'exp-site',
          name: 'Expedition Site',
          lat: 27.1751,
          lon: 78.0421,
        );

        final created = await endpoints.expedition.createExpedition(
          host,
          heritageSiteId: site.id!,
          title: 'Sunrise Walk',
          maxMembers: 4,
          isPublic: false,
        );
        final roomCode = created.expedition.roomCode;
        expect(roomCode.length, 6);
        expect(created.members.length, 1);

        // Invalid room code rejected.
        await expectLater(
          () => endpoints.expedition.joinExpedition(member, 'ZZZZZZ'),
          throwsA(isA<StateError>()),
        );

        // Unauthorized outsider cannot view private expedition.
        await expectLater(
          () => endpoints.expedition.getExpeditionDetails(
            outsider,
            created.expedition.id!,
          ),
          throwsA(isA<StateError>()),
        );

        // Member joins successfully.
        final joined = await endpoints.expedition.joinExpedition(
          member,
          roomCode,
        );
        expect(joined.members.length, 2);

        // Duplicate join rejected.
        await expectLater(
          () => endpoints.expedition.joinExpedition(member, roomCode),
          throwsA(isA<StateError>()),
        );

        // Non-host cannot start expedition.
        await expectLater(
          () => endpoints.expedition.startExpedition(
            member,
            created.expedition.id!,
          ),
          throwsA(isA<StateError>()),
        );

        // Host starts expedition.
        final started = await endpoints.expedition.startExpedition(
          host,
          created.expedition.id!,
        );
        expect(started.status, ExpeditionStatus.active);

        // Host leaves -> ownership transfers safely to member.
        final afterHostLeft = await endpoints.expedition.leaveExpedition(
          host,
          created.expedition.id!,
        );
        expect(afterHostLeft.hostId, memberProfile.id);

        // New host can end expedition.
        final ended = await endpoints.expedition.endExpedition(
          member,
          created.expedition.id!,
        );
        expect(ended.status, ExpeditionStatus.completed);
      },
    );

    test('8. Unauthorized stream subscription is rejected', () async {
      final host = await createAuthedSession('stream_host');
      final outsider = await createAuthedSession('stream_outsider');
      await endpoints.player.initializeProfile(
        host,
        username: 'stream_host',
        displayName: 'Stream Host',
        preferredLanguage: 'en',
      );
      await endpoints.player.initializeProfile(
        outsider,
        username: 'stream_outsider',
        displayName: 'Stream Outsider',
        preferredLanguage: 'en',
      );
      final site = await seedSite(
        slug: 'stream-site',
        name: 'Stream Site',
        lat: 28.6562,
        lon: 77.2410,
      );
      final created = await endpoints.expedition.createExpedition(
        host,
        heritageSiteId: site.id!,
        title: 'Live Stream Test',
        maxMembers: 6,
        isPublic: false,
      );

      await expectLater(
        () async {
          await for (final _ in endpoints.expedition.watchExpedition(
            outsider,
            created.expedition.id!,
          )) {}
        }(),
        throwsA(isA<StateError>()),
      );
    });
  });
}
