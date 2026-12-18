import 'dart:async';

import 'package:aneshannnn/screens/explore_screen.dart';
import 'package:aneshannnn/services/anveshan_service.dart';
import 'package:aneshannnn/services/location_service.dart';
import 'package:aneshannnn/theme/anveshan_theme.dart';
import 'package:aneshannnn/utils/geo_helpers.dart';
import 'package:aneshannnn/widgets/street_imagery_section.dart';
import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeService extends AnveshanService {
  final Future<List<HeritageSite>> Function() onListSites;
  const _FakeService(this.onListSites);

  @override
  Future<List<HeritageSite>> listActiveSites({int limit = 50}) => onListSites();

  @override
  Future<List<NearbyHeritageSite>> findNearbySites({
    required double latitude,
    required double longitude,
    double radiusMeters = 5000.0,
    int limit = 20,
  }) async => const [];

  @override
  Future<HeritageDetailBundle> getHeritageDetailBundle(
    int siteId, {
    bool forceRefresh = false,
  }) async {
    return HeritageDetailBundle(
      site: _site(id: siteId, name: 'Qutub Minar', lat: 28.5245, lon: 77.1855),
      enrichment: HeritageEnrichment(
        heritageSiteId: siteId,
        wikipediaTitle: 'Qutb Minar',
        wikipediaUrl: 'https://en.wikipedia.org/wiki/Qutb_Minar',
        summary: 'Qutb Minar is a minaret and victory tower in Delhi.',
        wikidataId: 'Q41982',
        constructionPeriod: '1199',
        historicalEra: 'Delhi Sultanate',
        unescoDesignation: 'UNESCO World Heritage Site',
        fetchedAt: DateTime.utc(2026, 1, 1),
      ),
      verifiedFacts: const [],
      gallery: [
        HeritageImage(
          title: 'File:Qutub_Minar.jpg',
          thumbnailUrl: 'https://upload.wikimedia.org/example-thumb.jpg',
          originalUrl: 'https://upload.wikimedia.org/example.jpg',
          description: 'View of Qutub Minar',
          photographer: 'Test Photographer',
          licenseName: 'CC BY-SA 4.0',
          licenseUrl: 'https://creativecommons.org/licenses/by-sa/4.0',
          commonsPageUrl:
              'https://commons.wikimedia.org/wiki/File:Qutub_Minar.jpg',
          attributionText: 'Test Photographer • CC BY-SA 4.0',
        ),
      ],
      streetImagery: const [],
      streetImageryAvailable: false,
      streetImageryNotice: 'MAPILLARY_ACCESS_TOKEN not set on server.',
    );
  }
}

class _FakeLocationService extends LocationService {
  final LocationAccessStatus status;
  final LocationFix? fix;

  const _FakeLocationService({required this.status, this.fix});

  @override
  Future<LocationAccessStatus> ensureForegroundPermission() async => status;

  @override
  Future<LocationFix> getCurrentPosition() async {
    if (fix == null) throw StateError('No GPS fix');
    return fix!;
  }
}

Widget _fakeMapBuilder(
  BuildContext context,
  List<HeritageSite> sites,
  LocationFix? playerLocation,
  void Function(HeritageSite site) onSiteTap,
) {
  return Stack(
    children: [
      const Center(child: Text('MapLibre Test Surface')),
      Center(
        child: Wrap(
          spacing: 8,
          children: [
            for (final site in sites)
              ActionChip(
                key: ValueKey('marker-${site.id}'),
                label: Text(site.name),
                onPressed: () => onSiteTap(site),
              ),
          ],
        ),
      ),
    ],
  );
}

HeritageSite _site({
  required int id,
  required String name,
  required double lat,
  required double lon,
  bool active = true,
}) {
  return HeritageSite(
    id: id,
    name: name,
    slug: name.toLowerCase().replaceAll(' ', '-'),
    description: 'Description for $name',
    city: 'Delhi',
    state: 'Delhi',
    country: 'India',
    latitude: lat,
    longitude: lon,
    geofenceRadiusMeters: 150,
    category: 'monument',
    isActive: active,
    isVerified: true,
  );
}

void main() {
  test(
    'geo_helpers validates coordinates, computes distance, and sorts nearby',
    () {
      final qutub = _site(
        id: 1,
        name: 'Qutub Minar',
        lat: 28.5245,
        lon: 77.1855,
      );
      final humayun = _site(
        id: 4,
        name: "Humayun's Tomb",
        lat: 28.5933,
        lon: 77.2507,
      );
      final taj = _site(id: 3, name: 'Taj Mahal', lat: 27.1751, lon: 78.0421);
      final invalid = _site(id: 99, name: 'Bad Site', lat: 95.0, lon: 77.0);

      expect(hasValidCoordinates(qutub), isTrue);
      expect(hasValidCoordinates(invalid), isFalse);
      expect(formatDistance(420), '420 m');
      expect(formatDistance(1540), '1.54 km');

      final nearby = computeNearbySites(
        sites: [taj, humayun, qutub, invalid],
        userLat: 28.5245,
        userLon: 77.1855,
        radiusMeters: 20000.0,
      );
      expect(nearby.length, 2);
      expect(nearby.first.site.name, 'Qutub Minar');
      expect(nearby[1].site.name, "Humayun's Tomb");
    },
  );

  testWidgets(
    'ExploreScreen renders markers, taps marker, and opens challenges',
    (
      tester,
    ) async {
      HeritageSite? openedSite;
      final sites = [
        _site(id: 10, name: 'Qutub Minar', lat: 28.5245, lon: 77.1855),
        _site(id: 20, name: 'Taj Mahal', lat: 27.1751, lon: 78.0421),
      ];

      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            body: ExploreScreen(
              service: _FakeService(() async => sites),
              locationService: const _FakeLocationService(
                status: LocationAccessStatus.granted,
                fix: LocationFix(
                  latitude: 28.5245,
                  longitude: 77.1855,
                  accuracyMeters: 12,
                ),
              ),
              mapBuilder: _fakeMapBuilder,
              onOpenSiteChallenges: (site) => openedSite = site,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('MapLibre Test Surface'), findsOneWidget);
      expect(find.byKey(const ValueKey('marker-10')), findsOneWidget);
      expect(find.byKey(const ValueKey('marker-20')), findsOneWidget);
      expect(find.text('Nearby Heritage Sites'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);

      await tester.tap(find.text('Nearby'));
      await tester.pumpAndSettle();
      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('marker-10')));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Start Challenge'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Start Challenge'), findsOneWidget);

      await tester.tap(find.text('Start Challenge'));
      await tester.pumpAndSettle();
      expect(openedSite?.id, 10);
    },
  );

  testWidgets(
    'ExploreScreen marker tap opens HeritageDetailScreen with attribution and empty Mapillary notice',
    (
      tester,
    ) async {
      final sites = [
        _site(id: 10, name: 'Qutub Minar', lat: 28.5245, lon: 77.1855),
      ];

      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            body: ExploreScreen(
              service: _FakeService(() async => sites),
              locationService: const _FakeLocationService(
                status: LocationAccessStatus.unsupported,
              ),
              mapBuilder: _fakeMapBuilder,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('marker-10')));
      await tester.pumpAndSettle();

      await tester.scrollUntilVisible(
        find.text('Historical Overview'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Historical Overview'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.textContaining('Test Photographer • CC BY-SA 4.0'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.textContaining('Test Photographer • CC BY-SA 4.0'),
        findsOneWidget,
      );
      await tester.scrollUntilVisible(
        find.textContaining('MAPILLARY_ACCESS_TOKEN not set on server.'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        find.textContaining('MAPILLARY_ACCESS_TOKEN not set on server.'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'StreetImagerySection displays informative empty state when unavailable',
    (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: const Scaffold(
            body: StreetImagerySection(
              items: [],
              notice: 'No Mapillary street-level imagery found nearby.',
            ),
          ),
        ),
      );

      expect(
        find.text('No Mapillary street-level imagery found nearby.'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'ExploreScreen shows permission denied and service disabled banners',
    (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            body: ExploreScreen(
              service: _FakeService(() async => []),
              locationService: const _FakeLocationService(
                status: LocationAccessStatus.denied,
              ),
              mapBuilder: _fakeMapBuilder,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('Location permission denied'), findsOneWidget);
      expect(find.text('No matching heritage sites'), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            body: ExploreScreen(
              key: UniqueKey(),
              service: _FakeService(() async => []),
              locationService: const _FakeLocationService(
                status: LocationAccessStatus.serviceDisabled,
              ),
              mapBuilder: _fakeMapBuilder,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('Device GPS is disabled'), findsOneWidget);
    },
  );

  testWidgets('ExploreScreen shows loading and error retry states', (
    tester,
  ) async {
    final completer = Completer<List<HeritageSite>>();
    await tester.pumpWidget(
      MaterialApp(
        theme: AnveshanTheme.buildDarkTheme(),
        home: Scaffold(
          body: ExploreScreen(
            service: _FakeService(() => completer.future),
            locationService: const _FakeLocationService(
              status: LocationAccessStatus.unsupported,
            ),
            mapBuilder: _fakeMapBuilder,
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Loading heritage sites...'), findsOneWidget);

    completer.completeError(Exception('Backend offline'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Backend offline'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
}
