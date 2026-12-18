import 'package:aneshannnn/screens/explore_screen.dart';
import 'package:aneshannnn/services/anveshan_service.dart';
import 'package:aneshannnn/services/location_service.dart';
import 'package:aneshannnn/theme/anveshan_theme.dart';
import 'package:aneshannnn/utils/map_style_loader.dart';
import 'package:aneshannnn/widgets/anveshan_transitions.dart';
import 'package:aneshannnn/widgets/anveshan_widgets.dart';
import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _NavTestService extends AnveshanService {
  final List<HeritageSite> sites;
  const _NavTestService(this.sites);

  @override
  Future<List<HeritageSite>> listActiveSites({int limit = 50}) async => sites;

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
    final site = sites.firstWhere(
      (s) => s.id == siteId,
      orElse: () => sites.first,
    );
    return HeritageDetailBundle(
      site: site,
      verifiedFacts: const [],
      gallery: const [],
      streetImagery: const [],
      streetImageryAvailable: false,
    );
  }
}

class _NoopLocationService extends LocationService {
  const _NoopLocationService();

  @override
  Future<LocationAccessStatus> ensureForegroundPermission() async =>
      LocationAccessStatus.unsupported;

  @override
  Future<LocationFix> getCurrentPosition() async =>
      throw StateError('Test mode');
}

void main() {
  testWidgets('AnveshanPageRoute pushes, pops, and respects reduced motion', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AnveshanTheme.buildDarkTheme(),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    AnveshanPageRoute<void>(
                      builder: (_) => const Scaffold(
                        body: Center(child: Text('Detail Page')),
                      ),
                    ),
                  );
                },
                child: const Text('Open Detail'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open Detail'));
    await tester.pumpAndSettle();
    expect(find.text('Detail Page'), findsOneWidget);

    Navigator.of(tester.element(find.text('Detail Page'))).pop();
    await tester.pumpAndSettle();
    expect(find.text('Open Detail'), findsOneWidget);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: MaterialApp(
          home: Builder(
            builder: (context) {
              expect(
                AnveshanMotion.resolve(context, AnveshanMotion.routePush),
                Duration.zero,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  });

  testWidgets(
    'Animation primitives render cleanly and dispose without ticker leaks',
    (tester) async {
      var selected = false;
      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: StatefulBuilder(
            builder: (context, setState) => Scaffold(
              body: Column(
                children: [
                  AnveshanFadeSlideIn(
                    child: AnveshanCategoryChip(
                      label: 'Cultural',
                      selected: selected,
                      onTap: () => setState(() => selected = !selected),
                    ),
                  ),
                  const AnveshanXpBar(progress: 0.65),
                  const AnveshanAnimatedCounter(value: 250, suffix: ' XP'),
                  const AnveshanSkeletonCard(height: 60),
                ],
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Cultural'));
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.text('250 XP'), findsOneWidget);
    },
  );

  testWidgets(
    'ExploreScreen opens and closes HeritageDetailScreen without recreating map on mobile and laptop viewports',
    (tester) async {
      final site = HeritageSite(
        id: 10,
        name: 'Machu Picchu',
        slug: 'machu-picchu',
        description: 'Incan citadel in the Andes.',
        city: 'Cusco',
        state: 'Cusco',
        country: 'Peru',
        latitude: -13.1631,
        longitude: -72.5450,
        geofenceRadiusMeters: 500,
        category: 'unesco_mixed',
        isActive: true,
      );

      for (final size in const [Size(360, 640), Size(1280, 800)]) {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.reset);

        var mapInitCount = 0;
        await tester.pumpWidget(
          MaterialApp(
            theme: AnveshanTheme.buildDarkTheme(),
            home: Scaffold(
              body: ExploreScreen(
                key: ValueKey(size),
                service: _NavTestService([site]),
                locationService: const _NoopLocationService(),
                mapBuilder: (_, _, _, _) => _CountingMapSurface(
                  key: const ValueKey('test-map'),
                  onInit: () => mapInitCount++,
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(mapInitCount, 1);

        await tester.tap(find.text('Machu Picchu').first);
        await tester.pumpAndSettle();
        expect(find.text('Incan citadel in the Andes.'), findsOneWidget);

        Navigator.of(
          tester.element(find.text('Incan citadel in the Andes.')),
        ).pop();
        await tester.pumpAndSettle();
        expect(mapInitCount, 1);
      }
    },
  );

  testWidgets(
    'Compact map style switcher toggles Default <-> Satellite without recreating map',
    (tester) async {
      final satJson = await MapStyleLoader.loadStyle(
        AnveshanMapStyle.satellite,
      );
      expect(satJson.contains('server.arcgisonline.com'), isTrue);
      expect(satJson.contains('place_country_major'), isTrue);

      final site = HeritageSite(
        id: 11,
        name: 'Petra',
        slug: 'petra',
        description: 'Nabataean caravan-city.',
        city: 'Ma\'an',
        state: 'Ma\'an',
        country: 'Jordan',
        latitude: 30.3285,
        longitude: 35.4444,
        geofenceRadiusMeters: 500,
        category: 'unesco_cultural',
        isActive: true,
      );

      var mapInitCount = 0;
      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            body: ExploreScreen(
              service: _NavTestService([site]),
              locationService: const _NoopLocationService(),
              mapBuilder: (_, _, _, _) => _CountingMapSurface(
                key: const ValueKey('style-switch-map'),
                onInit: () => mapInitCount++,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(mapInitCount, 1);
      expect(find.text('© OpenFreeMap • © OpenStreetMap'), findsOneWidget);

      // Default -> Satellite
      await tester.tap(find.byKey(const ValueKey('map-style-switcher-btn')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey('map-style-option-satellite')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Satellite'), findsOneWidget);
      expect(
        find.text(
          'Tiles © Esri, Maxar, Earthstar Geographics • Labels © OpenFreeMap',
        ),
        findsOneWidget,
      );
      expect(mapInitCount, 1);

      // Satellite -> Default
      await tester.tap(find.byKey(const ValueKey('map-style-switcher-btn')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('map-style-option-standard')));
      await tester.pumpAndSettle();
      expect(find.text('Default'), findsOneWidget);
      expect(find.text('© OpenFreeMap • © OpenStreetMap'), findsOneWidget);
      expect(mapInitCount, 1);

      // Heritage list & detail preview still work after style switches
      await tester.tap(find.text('Petra').first);
      await tester.pumpAndSettle();
      expect(find.text('Nabataean caravan-city.'), findsOneWidget);
    },
  );

  testWidgets(
    'Compact map style switcher toggles Default <-> Satellite without recreating map',
    (tester) async {
      final satJson = await MapStyleLoader.loadStyle(
        AnveshanMapStyle.satellite,
      );
      expect(satJson.contains('server.arcgisonline.com'), isTrue);
      expect(satJson.contains('place_country_major'), isTrue);

      final site = HeritageSite(
        id: 11,
        name: 'Petra',
        slug: 'petra',
        description: 'Nabataean caravan-city.',
        city: 'Ma\'an',
        state: 'Ma\'an',
        country: 'Jordan',
        latitude: 30.3285,
        longitude: 35.4444,
        geofenceRadiusMeters: 500,
        category: 'unesco_cultural',
        isActive: true,
      );

      var mapInitCount = 0;
      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            body: ExploreScreen(
              service: _NavTestService([site]),
              locationService: const _NoopLocationService(),
              mapBuilder: (_, _, _, _) => _CountingMapSurface(
                key: const ValueKey('style-switch-map'),
                onInit: () => mapInitCount++,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(mapInitCount, 1);
      expect(find.text('© OpenFreeMap • © OpenStreetMap'), findsOneWidget);

      // Default -> Satellite
      await tester.tap(find.byKey(const ValueKey('map-style-switcher-btn')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey('map-style-option-satellite')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Satellite'), findsOneWidget);
      expect(
        find.text(
          'Tiles © Esri, Maxar, Earthstar Geographics • Labels © OpenFreeMap',
        ),
        findsOneWidget,
      );
      expect(mapInitCount, 1);

      // Satellite -> Default
      await tester.tap(find.byKey(const ValueKey('map-style-switcher-btn')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('map-style-option-standard')));
      await tester.pumpAndSettle();
      expect(find.text('Default'), findsOneWidget);
      expect(find.text('© OpenFreeMap • © OpenStreetMap'), findsOneWidget);
      expect(mapInitCount, 1);

      // Heritage list & detail preview still work after style switches
      await tester.tap(find.text('Petra').first);
      await tester.pumpAndSettle();
      expect(find.text('Nabataean caravan-city.'), findsOneWidget);
    },
  );
}

class _CountingMapSurface extends StatefulWidget {
  final VoidCallback onInit;

  const _CountingMapSurface({super.key, required this.onInit});

  @override
  State<_CountingMapSurface> createState() => _CountingMapSurfaceState();
}

class _CountingMapSurfaceState extends State<_CountingMapSurface> {
  @override
  void initState() {
    super.initState();
    widget.onInit();
  }

  @override
  Widget build(BuildContext context) => const ColoredBox(color: Colors.black);
}
