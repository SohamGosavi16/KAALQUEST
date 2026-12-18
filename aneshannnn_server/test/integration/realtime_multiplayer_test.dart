import 'package:aneshannnn_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('ANVESHAN Phase 5 real-time multiplayer & GPS', (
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
          name: 'MP Test Site $slug',
          slug: slug,
          description: 'Multiplayer test heritage site',
          city: 'Delhi',
          state: 'Delhi',
          country: 'India',
          latitude: 28.5245,
          longitude: 77.1855,
          geofenceRadiusMeters: 200.0,
          category: 'monument',
          isActive: true,
          isVerified: true,
        ),
      );
    }

    test(
      'ephemeral live location enforces active status, auth, and accuracy',
      () async {
        final host = await createAuthedSession();
        final member = await createAuthedSession();
        final outsider = await createAuthedSession();

        await endpoints.player.initializeProfile(
          host,
          username: 'mp_host',
          displayName: 'MP Host',
          preferredLanguage: 'en',
        );
        await endpoints.player.initializeProfile(
          member,
          username: 'mp_member',
          displayName: 'MP Member',
          preferredLanguage: 'en',
        );
        await endpoints.player.initializeProfile(
          outsider,
          username: 'mp_outsider',
          displayName: 'MP Outsider',
          preferredLanguage: 'en',
        );

        final site = await seedSite('mp-loc-site');
        final created = await endpoints.expedition.createExpedition(
          host,
          heritageSiteId: site.id!,
          title: 'Live Loc Walk',
          maxMembers: 6,
          isPublic: false,
        );
        final expId = created.expedition.id!;

        await endpoints.expedition.joinExpedition(
          member,
          created.expedition.roomCode,
        );

        // Rejected while still in lobby status.
        await expectLater(
          () => endpoints.expedition.updateLocation(
            host,
            expeditionId: expId,
            latitude: 28.5245,
            longitude: 77.1855,
            accuracyMeters: 15.0,
          ),
          throwsA(isA<StateError>()),
        );

        await endpoints.expedition.startExpedition(host, expId);

        // Unauthorized outsider rejected.
        await expectLater(
          () => endpoints.expedition.updateLocation(
            outsider,
            expeditionId: expId,
            latitude: 28.5245,
            longitude: 77.1855,
            accuracyMeters: 10.0,
          ),
          throwsA(isA<StateError>()),
        );

        // Invalid coordinates rejected.
        await expectLater(
          () => endpoints.expedition.updateLocation(
            host,
            expeditionId: expId,
            latitude: 95.0,
            longitude: 77.1855,
          ),
          throwsA(isA<ArgumentError>()),
        );

        // Excessive GPS inaccuracy rejected (> 200m).
        await expectLater(
          () => endpoints.expedition.updateLocation(
            host,
            expeditionId: expId,
            latitude: 28.5245,
            longitude: 77.1855,
            accuracyMeters: 350.0,
          ),
          throwsA(isA<ArgumentError>()),
        );

        // Valid active member updates succeed.
        await endpoints.expedition.updateLocation(
          host,
          expeditionId: expId,
          latitude: 28.5245,
          longitude: 77.1855,
          accuracyMeters: 12.0,
        );
        await endpoints.expedition.updateLocation(
          member,
          expeditionId: expId,
          latitude: 28.5248,
          longitude: 77.1857,
          accuracyMeters: 18.0,
        );

        // Completing expedition blocks further location pings.
        await endpoints.expedition.endExpedition(host, expId);
        await expectLater(
          () => endpoints.expedition.updateLocation(
            member,
            expeditionId: expId,
            latitude: 28.5249,
            longitude: 77.1858,
            accuracyMeters: 10.0,
          ),
          throwsA(isA<StateError>()),
        );
      },
    );

    test(
      'multiplayer challenge completion updates leaderboard without duplicates',
      () async {
        final host = await createAuthedSession();
        final member = await createAuthedSession();

        await endpoints.player.initializeProfile(
          host,
          username: 'lb_host',
          displayName: 'LB Host',
          preferredLanguage: 'en',
        );
        final memberProfile = await endpoints.player.initializeProfile(
          member,
          username: 'lb_member',
          displayName: 'LB Member',
          preferredLanguage: 'en',
        );

        final site = await seedSite('mp-lb-site');
        final session = sessionBuilder.build();
        final challenge = await Challenge.db.insertRow(
          session,
          Challenge(
            heritageSiteId: site.id!,
            title: 'Arch Riddle',
            prompt: 'Which dynasty?',
            type: ChallengeType.riddle,
            xpReward: 120,
            expectedAnswer: 'Slave',
          ),
        );

        final created = await endpoints.expedition.createExpedition(
          host,
          heritageSiteId: site.id!,
          title: 'Leaderboard Run',
          maxMembers: 4,
          isPublic: false,
        );
        final expId = created.expedition.id!;
        await endpoints.expedition.joinExpedition(
          member,
          created.expedition.roomCode,
        );
        await endpoints.expedition.startExpedition(host, expId);

        // Member completes challenge -> leaderboard puts member first with 120 XP.
        final first = await endpoints.challenge.submitAnswer(
          member,
          challengeId: challenge.id!,
          answerText: 'slave',
          expeditionId: expId,
        );
        expect(first.xpAwarded, 120);

        // Duplicate attempt inside same expedition awards 0 XP.
        final second = await endpoints.challenge.submitAnswer(
          member,
          challengeId: challenge.id!,
          answerText: 'Slave',
          expeditionId: expId,
        );
        expect(second.xpAwarded, 0);

        final details = await endpoints.expedition.getExpeditionDetails(
          host,
          expId,
        );
        expect(details.members.length, 2);
        expect(details.members.first.userProfileId, memberProfile.id);
        expect(details.members.first.score, 120);
        expect(details.members[1].score, 0);
      },
    );
  });
}
