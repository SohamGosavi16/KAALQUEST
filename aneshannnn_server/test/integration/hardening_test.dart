import 'package:aneshannnn_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('ANVESHAN Phase 6 production hardening', (
    sessionBuilder,
    endpoints,
  ) {
    Future<TestSessionBuilder> createAuthedSession() async {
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

    Future<HeritageSite> seedSite(String slug) async {
      final session = sessionBuilder.build();
      return HeritageSite.db.insertRow(
        session,
        HeritageSite(
          name: 'Hardening Site $slug',
          slug: slug,
          description: 'Hardening test site',
          city: 'Delhi',
          state: 'Delhi',
          country: 'India',
          latitude: 28.5245,
          longitude: 77.1855,
          geofenceRadiusMeters: 150.0,
          category: 'monument',
          isActive: true,
          isVerified: true,
        ),
      );
    }

    test(
      'leave and rejoin preserves score without duplicate member rows',
      () async {
        final host = await createAuthedSession();
        final guest = await createAuthedSession();
        await endpoints.player.initializeProfile(
          host,
          username: 'rejoin_host',
          displayName: 'Rejoin Host',
          preferredLanguage: 'en',
        );
        await endpoints.player.initializeProfile(
          guest,
          username: 'rejoin_guest',
          displayName: 'Rejoin Guest',
          preferredLanguage: 'en',
        );

        final site = await seedSite('rejoin-site');
        final session = sessionBuilder.build();
        final challenge = await Challenge.db.insertRow(
          session,
          Challenge(
            heritageSiteId: site.id!,
            title: 'Rejoin Riddle',
            prompt: 'River?',
            type: ChallengeType.riddle,
            xpReward: 75,
            expectedAnswer: 'Yamuna',
          ),
        );

        final created = await endpoints.expedition.createExpedition(
          host,
          heritageSiteId: site.id!,
          title: 'Reconnect Room',
          maxMembers: 4,
          isPublic: false,
        );
        final expId = created.expedition.id!;
        await endpoints.expedition.joinExpedition(
          guest,
          created.expedition.roomCode,
        );
        await endpoints.expedition.startExpedition(host, expId);

        await endpoints.challenge.submitAnswer(
          guest,
          challengeId: challenge.id!,
          answerText: 'Yamuna',
          expeditionId: expId,
        );

        await endpoints.expedition.leaveExpedition(guest, expId);
        final rejoined = await endpoints.expedition.joinExpedition(
          guest,
          created.expedition.roomCode,
        );

        expect(rejoined.members.length, 2);
        final guestRow = rejoined.members.firstWhere(
          (m) => m.username == 'rejoin_guest',
        );
        expect(guestRow.isActive, isTrue);
        expect(guestRow.score, 75);
      },
    );

    test(
      'input sanitization rejects traversal, oversized answers, and bad coords',
      () async {
        final user = await createAuthedSession();
        await endpoints.player.initializeProfile(
          user,
          username: 'sec_user',
          displayName: 'Sec User',
          preferredLanguage: 'en',
        );

        final site = await seedSite('sec-site');
        final session = sessionBuilder.build();
        final challenge = await Challenge.db.insertRow(
          session,
          Challenge(
            heritageSiteId: site.id!,
            title: 'Sec Quiz',
            prompt: 'Prompt',
            type: ChallengeType.quiz,
            xpReward: 50,
            expectedAnswer: 'Ans',
          ),
        );

        await expectLater(
          () => endpoints.player.updateProfile(
            user,
            avatarStoragePath: '../etc/passwd',
          ),
          throwsA(isA<ArgumentError>()),
        );
        await expectLater(
          () => endpoints.player.updateProfile(
            user,
            avatarStoragePath: 'data:image/png;base64,AAA',
          ),
          throwsA(isA<ArgumentError>()),
        );
        await expectLater(
          () => endpoints.challenge.submitAnswer(
            user,
            challengeId: challenge.id!,
            answerText: 'a' * 501,
          ),
          throwsA(isA<ArgumentError>()),
        );
        await expectLater(
          () => endpoints.heritage.findNearby(
            sessionBuilder,
            latitude: 91.0,
            longitude: 77.0,
            radiusMeters: 1000,
            limit: 10,
          ),
          throwsA(isA<ArgumentError>()),
        );
        await expectLater(
          () => endpoints.heritage.findNearby(
            sessionBuilder,
            latitude: double.infinity,
            longitude: 77.0,
            radiusMeters: 1000,
            limit: 10,
          ),
          throwsA(anything),
        );
        await expectLater(
          () => endpoints.expedition.createExpedition(
            user,
            heritageSiteId: 0,
            title: 'Invalid Site',
            maxMembers: 4,
            isPublic: false,
          ),
          throwsA(isA<ArgumentError>()),
        );
      },
    );

    test('cancelled expedition rejects watchExpedition subscription', () async {
      final host = await createAuthedSession();
      await endpoints.player.initializeProfile(
        host,
        username: 'cancel_host',
        displayName: 'Cancel Host',
        preferredLanguage: 'en',
      );
      final site = await seedSite('cancel-site');
      final created = await endpoints.expedition.createExpedition(
        host,
        heritageSiteId: site.id!,
        title: 'Cancelled Room',
        maxMembers: 4,
        isPublic: false,
      );
      await endpoints.expedition.leaveExpedition(host, created.expedition.id!);

      await expectLater(
        () async {
          await for (final _ in endpoints.expedition.watchExpedition(
            host,
            created.expedition.id!,
          )) {}
        }(),
        throwsA(isA<StateError>()),
      );
    });
  });

  // Real concurrent PostgreSQL transaction tests (requires rollbackDatabase: disabled).
  withServerpod(
    'ANVESHAN Phase 6 concurrency',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      Future<TestSessionBuilder> createAuthedSession() async {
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

      Future<HeritageSite> seedSite(String slug) async {
        final session = sessionBuilder.build();
        return HeritageSite.db.insertRow(
          session,
          HeritageSite(
            name: 'Conc Site $slug',
            slug: slug,
            description: 'Concurrency test site',
            city: 'Delhi',
            state: 'Delhi',
            country: 'India',
            latitude: 28.5245,
            longitude: 77.1855,
            geofenceRadiusMeters: 150.0,
            category: 'monument',
            isActive: true,
            isVerified: true,
          ),
        );
      }

      test('concurrent challenge submissions award XP exactly once', () async {
        final alice = await createAuthedSession();
        await endpoints.player.initializeProfile(
          alice,
          username: 'conc_alice',
          displayName: 'Concurrent Alice',
          preferredLanguage: 'en',
        );
        final site = await seedSite('conc-ch');
        final session = sessionBuilder.build();
        final challenge = await Challenge.db.insertRow(
          session,
          Challenge(
            heritageSiteId: site.id!,
            title: 'Concurrency Quiz',
            prompt: 'Capital of Maurya Empire?',
            type: ChallengeType.quiz,
            xpReward: 100,
            expectedAnswer: 'Pataliputra',
          ),
        );

        final submissions = await Future.wait([
          endpoints.challenge.submitAnswer(
            alice,
            challengeId: challenge.id!,
            answerText: 'Pataliputra',
          ),
          endpoints.challenge.submitAnswer(
            alice,
            challengeId: challenge.id!,
            answerText: 'pataliputra',
          ),
          endpoints.challenge.submitAnswer(
            alice,
            challengeId: challenge.id!,
            answerText: 'PATALIPUTRA',
          ),
        ]);

        final totalAwarded = submissions.fold<int>(
          0,
          (sum, s) => sum + s.xpAwarded,
        );
        expect(totalAwarded, 100);

        final progress = await endpoints.player.getMyProgress(alice);
        expect(progress.totalXp, 125); // 100 + 25 First Discovery bonus
        expect(progress.challengesCompletedCount, 1);
      });

      test('concurrent expedition joins respect maxMembers capacity', () async {
        final host = await createAuthedSession();
        final joinerA = await createAuthedSession();
        final joinerB = await createAuthedSession();

        await endpoints.player.initializeProfile(
          host,
          username: 'cap_host',
          displayName: 'Cap Host',
          preferredLanguage: 'en',
        );
        await endpoints.player.initializeProfile(
          joinerA,
          username: 'cap_a',
          displayName: 'Cap A',
          preferredLanguage: 'en',
        );
        await endpoints.player.initializeProfile(
          joinerB,
          username: 'cap_b',
          displayName: 'Cap B',
          preferredLanguage: 'en',
        );

        final site = await seedSite('cap-site');
        final created = await endpoints.expedition.createExpedition(
          host,
          heritageSiteId: site.id!,
          title: 'Two Seat Room',
          maxMembers: 2,
          isPublic: false,
        );
        final code = created.expedition.roomCode;

        var successes = 0;
        var failures = 0;
        await Future.wait([
          endpoints.expedition
              .joinExpedition(joinerA, code)
              .then((_) => successes++)
              .catchError((_) {
                failures++;
                return 0;
              }),
          endpoints.expedition
              .joinExpedition(joinerB, code)
              .then((_) => successes++)
              .catchError((_) {
                failures++;
                return 0;
              }),
        ]);

        expect(successes, 1);
        expect(failures, 1);

        final details = await endpoints.expedition.getExpeditionDetails(
          host,
          created.expedition.id!,
        );
        expect(details.members.where((m) => m.isActive).length, 2);
      });
    },
  );
}
