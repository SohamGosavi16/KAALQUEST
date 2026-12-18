import 'dart:convert';

import 'package:aneshannnn/theme/anveshan_theme.dart';
import 'package:aneshannnn/widgets/expedition_gameplay_views.dart';
import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'ExpeditionItineraryCard supports voting, suggestions, and host ordering',
    (tester) async {
      int? votedSite;
      int? suggestedSite;
      List<int>? confirmedOrder;

      final dests = [
        ExpeditionDestinationInfo(
          id: 1,
          expeditionId: 10,
          heritageSiteId: 1,
          siteName: 'Qutub Minar',
          city: 'New Delhi',
          state: 'Delhi',
          description: '73-metre victory tower.',
          suggestedByProfileId: 1,
          suggestedByUsername: 'host',
          isSelected: true,
          orderIndex: 0,
          voteCount: 2,
          votedByMe: true,
        ),
        ExpeditionDestinationInfo(
          id: 2,
          expeditionId: 10,
          heritageSiteId: 2,
          siteName: 'Taj Mahal',
          city: 'Agra',
          state: 'UP',
          description: 'Ivory-white marble mausoleum.',
          suggestedByProfileId: 2,
          suggestedByUsername: 'guest',
          isSelected: false,
          orderIndex: 99,
          voteCount: 1,
          votedByMe: false,
        ),
      ];

      final allSites = [
        HeritageSite(
          id: 3,
          name: 'Hawa Mahal',
          slug: 'hawa-mahal',
          description: 'Palace of Winds',
          city: 'Jaipur',
          state: 'Rajasthan',
          country: 'India',
          latitude: 26.9239,
          longitude: 75.8267,
          geofenceRadiusMeters: 150,
          category: 'palace',
          isActive: true,
          isVerified: true,
        ),
      ];

      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            body: SingleChildScrollView(
              child: ExpeditionItineraryCard(
                destinations: dests,
                allSites: allSites,
                isHost: true,
                busy: false,
                onSuggestSite: (id) => suggestedSite = id,
                onToggleVote: (id) => votedSite = id,
                onConfirmItinerary: (ids) => confirmedOrder = ids,
              ),
            ),
          ),
        ),
      );

      expect(find.text('Expedition Itinerary (1 selected)'), findsOneWidget);
      expect(find.text('Qutub Minar'), findsOneWidget);
      expect(find.text('Taj Mahal'), findsOneWidget);

      await tester.tap(find.byType(ActionChip).last);
      expect(votedSite, 2);

      await tester.tap(find.text('Add Stop'));
      expect(confirmedOrder, [1, 2]);
      expect(suggestedSite, isNull);
    },
  );

  testWidgets(
    'ExpeditionTeamQuizStageView locks after submission and reveals answer',
    (tester) async {
      String? submitted;
      final challenge = Challenge(
        id: 5,
        heritageSiteId: 1,
        title: 'Minar Builder',
        prompt: 'Who began construction of Qutub Minar?',
        type: ChallengeType.quiz,
        optionsJson: jsonEncode(['Qutb ud-Din Aibak', 'Akbar']),
        difficulty: 1,
        xpReward: 50,
        orderIndex: 1,
        isActive: true,
      );

      final state = ExpeditionState(
        expeditionId: 10,
        stage: ExpeditionStage.teamQuiz,
        currentDestinationIndex: 0,
        currentHeritageSiteId: 1,
        currentChallengeId: 5,
        currentChallengeIndex: 0,
        stageStartedAt: DateTime.now().toUtc(),
        stageDataJson: jsonEncode({
          'roundNumber': 1,
          'totalQuestions': 3,
          'roundExpiresAt': DateTime.now()
              .toUtc()
              .add(const Duration(seconds: 25))
              .toIso8601String(),
          'answeredProfileIds': [1],
          'revealed': true,
          'correctAnswer': 'Qutb ud-Din Aibak',
        }),
        updatedAt: DateTime.now().toUtc(),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            body: ExpeditionTeamQuizStageView(
              challenge: challenge,
              gameState: state,
              myProfileId: 1,
              totalMembers: 2,
              busy: false,
              onSubmitAnswer: (a) => submitted = a,
            ),
          ),
        ),
      );

      expect(find.text('QUESTION 1 / 3'), findsOneWidget);
      expect(find.text('1/2 ANSWERED'), findsOneWidget);
      expect(find.text('Answer Locked'), findsOneWidget);
      expect(find.text('Answer: Qutb ud-Din Aibak'), findsOneWidget);
      expect(submitted, isNull);
    },
  );

  testWidgets(
    'ExpeditionGeoGuessrStageView handles missing imagery and ExpeditionResultsStageView displays team score',
    (tester) async {
      final geoState = ExpeditionState(
        expeditionId: 10,
        stage: ExpeditionStage.geoguessr,
        currentDestinationIndex: 0,
        currentHeritageSiteId: 1,
        currentChallengeIndex: 0,
        stageStartedAt: DateTime.now().toUtc(),
        stageDataJson: jsonEncode({
          'imageUrl': null,
          'isPanoramic': false,
          'imagerySource': 'None',
          'submittedProfileIds': <int>[],
        }),
        updatedAt: DateTime.now().toUtc(),
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  ExpeditionGeoGuessrStageView(
                    gameState: geoState,
                    myProfileId: 1,
                    totalMembers: 2,
                    busy: false,
                    onSubmitGuess: (_, _) {},
                    mapOverride: const Center(child: Text('Test Map')),
                  ),
                  ExpeditionResultsStageView(
                    gameState: geoState.copyWith(
                      stage: ExpeditionStage.completed,
                    ),
                    geoResults: [
                      ExpeditionGeoGuess(
                        expeditionId: 10,
                        heritageSiteId: 1,
                        userProfileId: 1,
                        username: 'host',
                        guessedLatitude: 28.5,
                        guessedLongitude: 77.2,
                        distanceKm: 0.45,
                        isCorrect: true,
                        pointsAwarded: 2742,
                        submittedAt: DateTime.utc(2026, 1, 1),
                      ),
                    ],
                    members: [
                      ExpeditionMemberInfo(
                        id: 1,
                        expeditionId: 10,
                        userProfileId: 1,
                        username: 'host',
                        displayName: 'Host',
                        role: ExpeditionMemberRole.host,
                        isActive: true,
                        score: 2792,
                        joinedAt: DateTime.utc(2026, 1, 1),
                      ),
                    ],
                    destinations: const [],
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      expect(find.textContaining('No imagery available'), findsOneWidget);
      expect(find.text('Expedition Completed!'), findsOneWidget);
      expect(find.text('TEAM: 2792 PTS'), findsOneWidget);
      expect(find.text('CORRECT'), findsOneWidget);
      expect(find.textContaining('@host: 0.45 km • +2742 pts'), findsOneWidget);
    },
  );
}
