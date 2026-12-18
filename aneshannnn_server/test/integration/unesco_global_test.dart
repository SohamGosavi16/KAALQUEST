import 'package:aneshannnn_server/src/services/challenge_seeder.dart';
import 'package:aneshannnn_server/src/services/heritage_seeder.dart';
import 'package:aneshannnn_server/src/services/unesco_global_seeder.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'ANVESHAN Phase 18B global UNESCO import, deduplication & world queries',
    (sessionBuilder, endpoints) {
      test(
        'imports global UNESCO whc001 idempotently, preserves Indian sites, and clusters at world zoom',
        () async {
          final session = sessionBuilder.build();
          await HeritageSeeder.seedVerifiedSites(session);
          await ChallengeSeeder.seedChallenges(session);

          final report1 = await UnescoGlobalSeeder.seedFromFile(session);
          expect(report1.totalRecordsRead, greaterThanOrEqualTo(1200));
          expect(report1.importedMain, greaterThan(1100));
          expect(report1.importedComponents, greaterThan(0));
          expect(report1.linkedExisting, greaterThan(0));

          // Re-running must be idempotent with zero new inserts.
          final report2 = await UnescoGlobalSeeder.seedFromFile(session);
          expect(report2.importedMain, 0);
          expect(report2.importedComponents, 0);

          // Non-UNESCO Maharashtra regional sites remain non-UNESCO.
          final nashik = await endpoints.heritage.queryGlobalSites(
            sessionBuilder,
            zoom: 6.0,
            district: 'Nashik',
            includeComponents: false,
            limit: 50,
            offset: 0,
          );
          expect(nashik.totalCount, 25);
          expect(nashik.sites.every((s) => !s.isUnesco), isTrue);

          // World zoom returns clusters instead of dumping thousands of pins.
          final world = await endpoints.heritage.queryGlobalSites(
            sessionBuilder,
            zoom: 1.5,
            includeComponents: false,
            limit: 50,
            offset: 0,
          );
          expect(world.totalCount, greaterThan(1200));
          expect(world.clusters, isNotEmpty);

          // Category filtering works for Cultural, Natural, Mixed.
          final natural = await endpoints.heritage.queryGlobalSites(
            sessionBuilder,
            zoom: 6.0,
            unescoCategory: 'Natural',
            includeComponents: false,
            limit: 50,
            offset: 0,
          );
          expect(natural.totalCount, greaterThan(150));
          expect(
            natural.sites.every((s) => s.unescoCategory == 'Natural'),
            isTrue,
          );

          // Global search finds non-Indian sites (e.g., Berat / Albania / 569).
          final search = await endpoints.heritage.queryGlobalSites(
            sessionBuilder,
            zoom: 1.5,
            query: '569',
            includeComponents: false,
            limit: 20,
            offset: 0,
          );
          expect(
            search.sites.any((s) => s.unescoId == '569'),
            isTrue,
          );

          final countries = await endpoints.heritage.listCountries(
            sessionBuilder,
          );
          expect(countries.length, greaterThan(100));
        },
      );
    },
  );
}
