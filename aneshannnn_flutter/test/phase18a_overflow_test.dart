import 'package:aneshannnn/screens/explore_screen.dart';
import 'package:aneshannnn/services/anveshan_service.dart';
import 'package:aneshannnn/services/location_service.dart';
import 'package:aneshannnn/theme/anveshan_theme.dart';
import 'package:aneshannnn/widgets/anveshan_widgets.dart';
import 'package:aneshannnn/widgets/expedition_gameplay_views.dart';
import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _OverflowTestService extends AnveshanService {
  const _OverflowTestService();

  @override
  Future<List<HeritageSite>> listActiveSites({int limit = 200}) async => [
    HeritageSite(
      id: 1,
      name:
          'Historic Centres of Berat and Gjirokastra — Museum-City of Gjirokastra',
      slug: 'berat-gjirokastra',
      description:
          'Very long UNESCO description that wraps cleanly across lines without causing any RenderFlex overflow.',
      city: 'Gjirokastra',
      state: 'Europe and North America',
      country: 'Albania',
      latitude: 40.0742,
      longitude: 20.1408,
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
  ];
}

class _OverflowTestLocation extends LocationService {
  const _OverflowTestLocation();

  @override
  Future<LocationAccessStatus> ensureForegroundPermission() async =>
      LocationAccessStatus.denied;
}

void main() {
  testWidgets(
    'ExploreScreen and ExpeditionItineraryCard render without overflow on 360x640',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 640));
      addTearDown(() => tester.binding.setSurfaceSize(null));

      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            resizeToAvoidBottomInset: false,
            body: ExploreScreen(
              service: const _OverflowTestService(),
              locationService: const _OverflowTestLocation(),
              mapBuilder: (_, _, _, _) => const SizedBox.expand(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(AnveshanHeritageRowCard), findsOneWidget);

      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ExpeditionItineraryCard(
                  destinations: [
                    ExpeditionDestinationInfo(
                      id: 1,
                      expeditionId: 1,
                      heritageSiteId: 1,
                      siteName:
                          'Chhatrapati Shivaji Maharaj Terminus (formerly Victoria Terminus)',
                      city: 'Mumbai',
                      state: 'Maharashtra',
                      description: 'Victorian Gothic Revival terminus',
                      suggestedByProfileId: 1,
                      suggestedByUsername: 'explorer',
                      voteCount: 3,
                      votedByMe: true,
                      isSelected: true,
                      orderIndex: 0,
                    ),
                  ],
                  allSites: [
                    HeritageSite(
                      id: 2,
                      name:
                          'Siddheshwar, Devi & Vishnu Temples, Toka (Godavari-Pravara Sangam)',
                      slug: 'toka',
                      description: 'Temple complex',
                      city: 'Toka',
                      state: 'Maharashtra',
                      country: 'India',
                      latitude: 19.6225,
                      longitude: 75.0153,
                      category: 'temple',
                      isActive: true,
                      isVerified: true,
                    ),
                  ],
                  isHost: true,
                  busy: false,
                  onSuggestSite: (_) {},
                  onToggleVote: (_) {},
                  onConfirmItinerary: (_) {},
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
    },
  );
}
