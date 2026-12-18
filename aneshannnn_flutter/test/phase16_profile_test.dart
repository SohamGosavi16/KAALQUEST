import 'dart:convert';

import 'package:aneshannnn/screens/profile_screen.dart';
import 'package:aneshannnn/services/anveshan_service.dart';
import 'package:aneshannnn/theme/anveshan_theme.dart';
import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _Phase16FakeService extends AnveshanService {
  const _Phase16FakeService();

  @override
  Future<UserProfile> ensureMyProfile() async => UserProfile(
    id: 1,
    authUserId: UuidValue.fromString('00000000-0000-0000-0000-000000000001'),
    username: 'soham_explorer',
    displayName: 'Soham',
    createdAt: DateTime.utc(2026, 1, 1),
    updatedAt: DateTime.utc(2026, 1, 1),
  );

  @override
  Future<PlayerStats> getMyStats() async => PlayerStats(
    userProfileId: 1,
    username: 'soham_explorer',
    displayName: 'Soham',
    totalXp: 400,
    level: 2,
    rankTitle: 'Novice Explorer',
    selectedTitle: 'Heritage Explorer',
    unlockedTitlesJson: jsonEncode(['Novice Explorer', 'Heritage Explorer']),
    sitesDiscoveredCount: 2,
    challengesCompletedCount: 3,
    expeditionsCompletedCount: 1,
    achievementsJson: jsonEncode([
      {
        'id': 'first_discovery',
        'name': 'First Discovery',
        'description': 'Completed your first challenge.',
        'icon': 'explore',
        'xpReward': 25,
      },
    ]),
    siteTitlesJson: '{}',
    totalSubmissions: 3,
    approvedSubmissions: 3,
  );

  @override
  Future<List<ExpeditionHistoryEntry>> getExpeditionHistory({
    int limit = 20,
  }) async => [
    ExpeditionHistoryEntry(
      expeditionId: 7,
      title: 'Delhi Walk',
      roomCode: 'ABC123',
      sitesVisitedCount: 2,
      siteNames: ['Qutub Minar', 'Red Fort'],
      myScore: 2800,
      myRank: 1,
      totalMembers: 2,
      geoGuessesCount: 1,
      geoCorrectCount: 1,
      completedAt: DateTime.utc(2026, 12, 16),
    ),
  ];

  @override
  Future<List<LeaderboardEntry>> getLeaderboard({
    String scope = 'global',
    int limit = 25,
  }) async => [
    LeaderboardEntry(
      rank: 1,
      userProfileId: 1,
      username: 'soham_explorer',
      displayName: 'Soham',
      selectedTitle: 'Heritage Explorer',
      totalXp: 400,
      level: 2,
      challengesCompleted: 3,
      expeditionsCompleted: 1,
    ),
  ];
}

void main() {
  testWidgets(
    'ProfileScreen displays level, title, achievements, history, and leaderboards',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            body: ProfileScreen(
              service: const _Phase16FakeService(),
              onSignOut: () async {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Level 2'), findsOneWidget);
      expect(find.text('HERITAGE EXPLORER'), findsOneWidget);
      expect(find.text('First Discovery'), findsOneWidget);
      expect(find.text('Delhi Walk'), findsOneWidget);

      await tester.tap(find.text('Leaderboards'));
      await tester.pumpAndSettle();
      expect(find.text('Explorer Leaderboards'), findsOneWidget);
      expect(find.text('Global'), findsOneWidget);
      expect(find.text('Weekly'), findsOneWidget);
      expect(find.text('Party'), findsOneWidget);
    },
  );
}
