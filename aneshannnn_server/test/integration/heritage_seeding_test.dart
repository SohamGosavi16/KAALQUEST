import 'package:aneshannnn_server/src/generated/protocol.dart';
import 'package:aneshannnn_server/src/services/heritage_seeder.dart';
import 'package:aneshannnn_server/src/services/historical_fact_seeder.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('ANVESHAN heritage seeding & expedition site validation', (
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

    test(
      'multiple seed executions do not create duplicate heritage sites',
      () async {
        final session = sessionBuilder.build();

        final firstInserted = await HeritageSeeder.seedVerifiedSites(session);
        expect(firstInserted, 76);

        final secondInserted = await HeritageSeeder.seedVerifiedSites(session);
        expect(secondInserted, 0);

        final firstFacts = await HistoricalFactSeeder.seedRegionalFacts(
          session,
        );
        expect(firstFacts, 150);
        final secondFacts = await HistoricalFactSeeder.seedRegionalFacts(
          session,
        );
        expect(secondFacts, 0);

        final active = await endpoints.heritage.listActiveSites(
          sessionBuilder,
          limit: 200,
        );
        expect(active.length, 76);
        expect(active.map((s) => s.slug).toSet().length, 76);
        for (final site in active) {
          expect(site.latitude, inInclusiveRange(-90.0, 90.0));
          expect(site.longitude, inInclusiveRange(-180.0, 180.0));
        }

        final regional = active.where((s) => s.district != null).toList();
        expect(regional.length, 50);
        expect(regional.every((s) => !s.isUnesco), isTrue);
        expect(regional.where((s) => s.district == 'Nashik').length, 25);
        expect(regional.where((s) => s.district == 'Dhule').length, 7);
        expect(regional.where((s) => s.district == 'Ahilyanagar').length, 10);
        expect(regional.where((s) => s.district == 'Jalgaon').length, 8);

        // Newly seeded sites also appear in Explore nearby search.
        final nearby = await endpoints.heritage.findNearby(
          sessionBuilder,
          latitude: 28.5245,
          longitude: 77.1855,
          radiusMeters: 20000.0,
          limit: 20,
        );
        expect(nearby.any((n) => n.site.slug == 'qutub-minar'), isTrue);

        final ajantaNearby = await endpoints.heritage.findNearby(
          sessionBuilder,
          latitude: 20.5531,
          longitude: 75.7002,
          radiusMeters: 5000.0,
          limit: 10,
        );
        expect(ajantaNearby.any((n) => n.site.slug == 'ajanta-caves'), isTrue);
      },
    );

    test(
      'valid active seeded site creates expedition; invalid/inactive fail cleanly',
      () async {
        final session = sessionBuilder.build();
        await HeritageSeeder.seedVerifiedSites(session);

        final host = await createAuthedSession();
        await endpoints.player.initializeProfile(
          host,
          username: 'seed_host',
          displayName: 'Seed Host',
          preferredLanguage: 'en',
        );

        final activeSites = await endpoints.heritage.listActiveSites(
          sessionBuilder,
          limit: 50,
        );
        expect(activeSites, isNotEmpty);

        final created = await endpoints.expedition.createExpedition(
          host,
          heritageSiteId: activeSites.first.id!,
          title: 'Seeded Site Walk',
          maxMembers: 6,
          isPublic: false,
        );
        expect(created.expedition.heritageSiteId, activeSites.first.id);

        // Invalid/non-existent site ID throws clean HeritageSiteNotFoundException.
        await expectLater(
          () => endpoints.expedition.createExpedition(
            host,
            heritageSiteId: 999999,
            title: 'Missing Site',
            maxMembers: 6,
            isPublic: false,
          ),
          throwsA(isA<HeritageSiteNotFoundException>()),
        );

        // Inactive site throws clean HeritageSiteNotFoundException.
        final inactiveSite = await HeritageSite.db.insertRow(
          session,
          HeritageSite(
            name: 'Closed Site',
            slug: 'closed-site',
            description: 'Temporarily closed',
            city: 'Delhi',
            state: 'Delhi',
            country: 'India',
            latitude: 28.5,
            longitude: 77.2,
            geofenceRadiusMeters: 100.0,
            category: 'monument',
            isActive: false,
            isVerified: true,
          ),
        );
        await expectLater(
          () => endpoints.expedition.createExpedition(
            host,
            heritageSiteId: inactiveSite.id!,
            title: 'Inactive Site Walk',
            maxMembers: 6,
            isPublic: false,
          ),
          throwsA(isA<HeritageSiteNotFoundException>()),
        );
      },
    );
  });
}
