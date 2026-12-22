import 'dart:typed_data';

import 'package:aneshannnn/screens/street_view_game_screen.dart';
import 'package:aneshannnn/services/anveshan_service.dart';
import 'package:aneshannnn/theme/anveshan_theme.dart';
import 'package:aneshannnn/widgets/street_view_panorama.dart';
import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeStreetViewService extends AnveshanService {
  const _FakeStreetViewService();

  @override
  Future<List<StreetViewGameResult>> getStreetViewHistory({
    int limit = 20,
  }) async => [];

  @override
  Future<List<StreetViewGameResult>> getStreetViewLeaderboard({
    int limit = 20,
  }) async => [];

  @override
  Future<StreetViewRoundView> startStreetViewGame({
    int rounds = 5,
    int? expeditionId,
  }) async {
    final now = DateTime.now().toUtc();
    return StreetViewRoundView(
      roundId: 101,
      gameId: 1,
      roundNumber: 1,
      totalRounds: 5,
      panoramaId: null,
      imagerySource: null,
      imageUrl: null,
      attribution: null,
      isPanoramic: false,
      imageryDate: null,
      isStreetViewVerified: false,
      options: [
        MonumentOption(siteId: 1, name: 'Qutub Minar'),
        MonumentOption(siteId: 2, name: 'Red Fort (Lal Qila)'),
        MonumentOption(siteId: 3, name: 'Taj Mahal'),
        MonumentOption(siteId: 4, name: "Humayun's Tomb"),
      ],
      startedAt: now,
      expiresAt: now.add(const Duration(seconds: 60)),
      isLocked: false,
    );
  }

  @override
  Future<StreetViewRoundReveal> submitStreetViewGuess({
    required int roundId,
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
  }) async {
    return StreetViewRoundReveal(
      roundId: roundId,
      gameId: 1,
      roundNumber: 1,
      correctSiteId: 1,
      correctSiteName: 'Qutub Minar',
      actualLatitude: 28.5245,
      actualLongitude: 77.1855,
      guessedSiteId: guessedSiteId,
      guessedLatitude: guessedLatitude,
      guessedLongitude: guessedLongitude,
      distanceMeters: 0,
      monumentScore: 2000,
      locationScore: 3000,
      totalScore: 5000,
      isCorrectMonument: true,
      isTimedOut: false,
      gameCompleted: false,
    );
  }
}

class _MemoryTileProvider extends TileProvider {
  static final Uint8List _transparentPng = Uint8List.fromList(const [
    0x89,
    0x50,
    0x4E,
    0x47,
    0x0D,
    0x0A,
    0x1A,
    0x0A,
    0x00,
    0x00,
    0x00,
    0x0D,
    0x49,
    0x48,
    0x44,
    0x52,
    0x00,
    0x00,
    0x00,
    0x01,
    0x00,
    0x00,
    0x00,
    0x01,
    0x08,
    0x06,
    0x00,
    0x00,
    0x00,
    0x1F,
    0x15,
    0xC4,
    0x89,
    0x00,
    0x00,
    0x00,
    0x0A,
    0x49,
    0x44,
    0x41,
    0x54,
    0x78,
    0x9C,
    0x63,
    0x00,
    0x01,
    0x00,
    0x00,
    0x05,
    0x00,
    0x01,
    0x0D,
    0x0A,
    0x2D,
    0xB4,
    0x00,
    0x00,
    0x00,
    0x00,
    0x49,
    0x45,
    0x4E,
    0x44,
    0xAE,
    0x42,
    0x60,
    0x82,
  ]);

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) {
    return MemoryImage(_transparentPng);
  }
}

void main() {
  testWidgets('StreetViewPanorama shows graceful fallback when unavailable', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AnveshanTheme.buildDarkTheme(),
        home: const Scaffold(
          body: StreetViewPanorama(imageUrl: null),
        ),
      ),
    );
    expect(find.text('Street-level imagery unavailable'), findsOneWidget);
  });

  testWidgets('StreetViewGameScreen plays round and reveals score', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AnveshanTheme.buildDarkTheme(),
        home: Scaffold(
          body: StreetViewGameScreen(
            service: const _FakeStreetViewService(),
            tileProvider: _MemoryTileProvider(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Start 5-Round Challenge'), findsOneWidget);
    await tester.tap(find.text('Start 5-Round Challenge'));
    await tester.pumpAndSettle();

    expect(find.text('ROUND 1/5'), findsOneWidget);
    expect(find.text('Qutub Minar'), findsOneWidget);

    await tester.tap(find.text('Qutub Minar'));
    await tester.pump();
    await tester.scrollUntilVisible(
      find.text('Lock & Submit Guess'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Lock & Submit Guess'));
    await tester.pumpAndSettle();

    expect(find.text('CORRECT MONUMENT'), findsOneWidget);
    expect(find.text('+5000 points'), findsOneWidget);
  });

  testWidgets(
    'StreetViewPanorama handles long UNESCO/Wikimedia attribution without overflow on narrow mobile and desktop widths',
    (tester) async {
      const longAttr =
          'UNESCO World Heritage Centre (https://whc.unesco.org/en/list/252) • Photograph by Very Long Photographer Name • CC BY-SA 4.0';

      for (final width in const [320.0, 900.0]) {
        for (final source in const ['unesco', 'wikimedia', 'mapillary']) {
          await tester.pumpWidget(
            MaterialApp(
              theme: AnveshanTheme.buildDarkTheme(),
              home: Scaffold(
                body: Center(
                  child: SizedBox(
                    width: width,
                    height: 210,
                    child: StreetViewPanorama(
                      imageUrl: 'https://example.com/photo.jpg',
                      imagerySource: source,
                      attribution: longAttr,
                      imageryDate: '2026-12-18',
                    ),
                  ),
                ),
              ),
            ),
          );
          await tester.pump();
          expect(tester.takeException(), isNull);
          expect(find.textContaining('UNESCO World Heritage'), findsWidgets);
        }
      }
    },
  );

  testWidgets(
    'StreetViewPanorama handles long UNESCO/Wikimedia attribution without overflow on narrow mobile and desktop widths',
    (tester) async {
      const longAttr =
          'UNESCO World Heritage Centre (https://whc.unesco.org/en/list/252) • Photograph by Very Long Photographer Name • CC BY-SA 4.0';

      for (final width in const [320.0, 900.0]) {
        for (final source in const ['unesco', 'wikimedia', 'mapillary']) {
          await tester.pumpWidget(
            MaterialApp(
              theme: AnveshanTheme.buildDarkTheme(),
              home: Scaffold(
                body: Center(
                  child: SizedBox(
                    width: width,
                    height: 210,
                    child: StreetViewPanorama(
                      imageUrl: 'https://example.com/photo.jpg',
                      imagerySource: source,
                      attribution: longAttr,
                      imageryDate: '2026-12-18',
                    ),
                  ),
                ),
              ),
            ),
          );
          await tester.pump();
          expect(tester.takeException(), isNull);
          expect(find.textContaining('UNESCO World Heritage'), findsWidgets);
        }
      }
    },
  );

  testWidgets(
    'StreetViewPanorama shows Retry control on load failure without crashing',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: const Scaffold(
            body: SizedBox(
              width: 360,
              height: 210,
              child: StreetViewPanorama(
                imageUrl: 'https://whc.unesco.org/document/141290',
                imagerySource: 'unesco',
                attribution: 'UNESCO World Heritage Centre',
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Unable to load imagery'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
      await tester.tap(find.text('Retry'));
      await tester.pump();
      expect(tester.takeException(), isNull);
    },
  );
}
