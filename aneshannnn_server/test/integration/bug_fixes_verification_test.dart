import 'package:aneshannnn_server/src/generated/protocol.dart';
import 'package:aneshannnn_server/src/services/challenge_seeder.dart';
import 'package:aneshannnn_server/src/services/heritage_deduplication_service.dart';
import 'package:aneshannnn_server/src/services/heritage_seeder.dart';
import 'package:aneshannnn_server/src/services/mystery_location_seeder.dart';
import 'package:aneshannnn_server/src/services/unesco_quiz_seeder.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'ANVESHAN Global Heritage, Quiz & GeoGuessr Bug Fixes',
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

      late TestSessionBuilder playerSession;

      setUpAll(() async {
        playerSession = await createAuthedSession();
        await endpoints.player.ensureMyProfile(playerSession);

        final s = sessionBuilder.build();
        try {
          await HeritageSeeder.seedVerifiedSites(s);
          // Insert a simulated duplicate Qutb Minar record to verify dedup.
          final now = DateTime.now().toUtc();
          await HeritageSite.db.insertRow(
            s,
            HeritageSite(
              name: 'Qutb Minar and its Monuments, Delhi',
              slug: 'unesco-233-qutb-minar-test-dup',
              unescoId: '233',
              unescoCategory: 'Cultural',
              yearInscribed: 1993,
              description: 'Duplicate UNESCO row for test.',
              city: 'India',
              state: 'Delhi',
              country: 'India',
              region: 'Asia and the Pacific',
              isComponent: false,
              latitude: 28.526,
              longitude: 77.185,
              geofenceRadiusMeters: 500,
              category: 'unesco_cultural',
              isActive: true,
              createdAt: now,
              updatedAt: now,
            ),
          );
          await HeritageDeduplicationService.reconcileDuplicates(s);
          await ChallengeSeeder.seedChallenges(s);

          // Seed multi-country global UNESCO sites with verified externalImageUrl.
          final globalSites = [
            ('Petra', 'unesco-326-gg', '326', 'Jordan', 30.3285, 35.4444),
            (
              'Historic Sanctuary of Machu Picchu',
              'unesco-274-gg',
              '274',
              'Peru',
              -13.1631,
              -72.5450,
            ),
            (
              'Acropolis, Athens',
              'unesco-404-gg',
              '404',
              'Greece',
              37.9715,
              23.7257,
            ),
            ('Angkor', 'unesco-668-gg', '668', 'Cambodia', 13.4125, 103.8670),
            ('Colosseum Rome', 'unesco-91-gg', '91', 'Italy', 41.8902, 12.4922),
          ];
          for (final g in globalSites) {
            await HeritageSite.db.insertRow(
              s,
              HeritageSite(
                name: g.$1,
                slug: g.$2,
                unescoId: g.$3,
                unescoCategory: 'Cultural',
                yearInscribed: 1985,
                description: 'Verified global UNESCO site ${g.$1}.',
                city: g.$4,
                state: g.$4,
                country: g.$4,
                region: 'Global',
                externalImageUrl:
                    'https://whc.unesco.org/uploads/sites/site_${g.$3}.jpg',
                isComponent: false,
                latitude: g.$5,
                longitude: g.$6,
                geofenceRadiusMeters: 500,
                category: 'unesco_cultural',
                isActive: true,
                createdAt: now,
                updatedAt: now,
              ),
            );
          }

          await UnescoQuizSeeder.seedGlobalUnescoChallenges(s);
          await MysteryLocationSeeder.seedFromHeritageSites(
            s,
            fetchRemoteImagery: false,
          );
        } finally {
          await s.close();
        }
      });

      test(
        '1 & 10. Canonical heritage names, duplicate prevention, and idempotent seeding',
        () async {
          final s = sessionBuilder.build();
          try {
            final qutubRows = await HeritageSite.db.find(
              s,
              where: (t) => t.unescoId.equals('233') & t.isActive.equals(true),
            );
            expect(qutubRows.length, 1);
            expect(qutubRows.first.name, 'Qutb Minar and its Monuments, Delhi');

            // Re-running deduplication and seeders must be idempotent.
            expect(
              await HeritageDeduplicationService.reconcileDuplicates(s),
              0,
            );
            expect(await HeritageSeeder.seedVerifiedSites(s), 0);
            expect(await ChallengeSeeder.seedChallenges(s), 0);
            expect(await UnescoQuizSeeder.seedGlobalUnescoChallenges(s), 0);
          } finally {
            await s.close();
          }

          final search = await endpoints.heritage.queryGlobalSites(
            playerSession,
            query: 'Qutb Minar',
            zoom: 1.5,
            includeComponents: false,
            limit: 50,
            offset: 0,
          );
          expect(
            search.sites.where((x) => x.unescoId == '233').length,
            1,
          );
        },
      );

      test(
        '2, 3 & 4. Indian UNESCO, Maharashtra regional, and global UNESCO quizzes retrieve cleanly',
        () async {
          final indiaSites = await endpoints.challenge.getSitesForChallenges(
            playerSession,
            country: 'India',
            limit: 100,
            offset: 0,
          );
          expect(indiaSites.sites.length, greaterThanOrEqualTo(70));

          // Indian UNESCO (Taj Mahal)
          final taj = indiaSites.sites.firstWhere(
            (s) => s.slug == 'taj-mahal-agra',
          );
          final tajChallenges = await endpoints.challenge.getChallengesForSite(
            playerSession,
            taj.id!,
          );
          expect(tajChallenges.length, 3);

          // Maharashtra regional (Pandavleni Caves)
          final pandavleni = indiaSites.sites.firstWhere(
            (s) => s.slug == 'pandavleni-caves-nashik',
          );
          final mahChallenges = await endpoints.challenge.getChallengesForSite(
            playerSession,
            pandavleni.id!,
          );
          expect(mahChallenges.length, 3);

          // Global UNESCO (Petra)
          final jordanSites = await endpoints.challenge.getSitesForChallenges(
            playerSession,
            country: 'Jordan',
            limit: 50,
            offset: 0,
          );
          final petra = jordanSites.sites.firstWhere(
            (s) => s.unescoId == '326',
          );
          final petraChallenges = await endpoints.challenge
              .getChallengesForSite(
                playerSession,
                petra.id!,
              );
          expect(petraChallenges.length, greaterThanOrEqualTo(3));
        },
      );

      test(
        '5, 6, 7 & 8. GeoGuessr selects across multiple countries globally, excludes invalid coords, and never leaks target coords',
        () async {
          final round1 = await endpoints.streetView.startGame(
            playerSession,
            rounds: 5,
          );
          final gameId = round1.gameId;

          final countries = <String>{};
          final s = sessionBuilder.build();
          try {
            final rounds = await StreetViewRound.db.find(
              s,
              where: (t) => t.gameId.equals(gameId),
              orderBy: (t) => t.roundNumber,
            );
            expect(rounds.length, 5);
            for (final r in rounds) {
              final ml = await MysteryLocation.db.findById(
                s,
                r.mysteryLocationId,
              );
              expect(ml, isNotNull);
              expect(ml!.latitude.isFinite, isTrue);
              expect(ml.longitude.isFinite, isTrue);
              final hs = await HeritageSite.db.findById(s, ml.heritageSiteId);
              expect(hs, isNotNull);
              countries.add(hs!.country);
            }
          } finally {
            await s.close();
          }

          // Must select from multiple countries globally, not only India.
          expect(countries.length, greaterThanOrEqualTo(4));
          expect(countries.any((c) => c != 'India'), isTrue);

          // Sanitized round view must not contain target coordinates.
          final jsonView = round1.toJson();
          expect(jsonView.containsKey('targetLatitude'), isFalse);
          expect(jsonView.containsKey('targetLongitude'), isFalse);
        },
      );
    },
  );
}
