import 'dart:async';

import 'package:aneshannnn/screens/challenges_screen.dart';
import 'package:aneshannnn/screens/expeditions_screen.dart';
import 'package:aneshannnn/screens/explore_screen.dart';
import 'package:aneshannnn/services/anveshan_service.dart';
import 'package:aneshannnn/services/location_service.dart';
import 'package:aneshannnn/theme/anveshan_theme.dart';
import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _StabilityFakeService extends AnveshanService {
  final List<HeritageSite> sites;
  final List<Challenge> challenges;
  final UserProfile? profile;
  final Stream<ExpeditionEvent>? expeditionStream;
  final Future<ChallengeSubmission> Function(int challengeId, String answer)?
  onSubmitAnswer;

  const _StabilityFakeService({
    this.sites = const [],
    this.challenges = const [],
    this.profile,
    this.expeditionStream,
    this.onSubmitAnswer,
  });

  @override
  Future<List<HeritageSite>> listActiveSites({int limit = 50}) async => sites;

  @override
  Future<UserProfile?> getMyProfile() async => profile;

  @override
  Future<List<Challenge>> getChallengesForSite(int siteId) async => challenges;

  @override
  Future<List<int>> getCompletedChallengeIds({int? siteId}) async => const [];

  @override
  Future<ChallengeSubmission> submitAnswer({
    required int challengeId,
    required String answerText,
    int? expeditionId,
  }) async {
    if (onSubmitAnswer != null) {
      return onSubmitAnswer!(challengeId, answerText);
    }
    return ChallengeSubmission(
      id: 1,
      challengeId: challengeId,
      userProfileId: 1,
      answerText: answerText,
      verificationStatus: SubmissionStatus.approved,
      verificationNotes: 'Answer verified on server.',
      xpAwarded: 50,
      submittedAt: DateTime.utc(2026, 1, 1),
      verifiedAt: DateTime.utc(2026, 1, 1),
    );
  }

  @override
  Stream<ExpeditionEvent> watchExpedition(int expeditionId) =>
      expeditionStream ?? const Stream.empty();
}

class _FakeLocationService extends LocationService {
  const _FakeLocationService();

  @override
  Future<LocationAccessStatus> ensureForegroundPermission() async =>
      LocationAccessStatus.granted;

  @override
  Future<LocationFix> getCurrentPosition() async => const LocationFix(
    latitude: 28.5245,
    longitude: 77.1855,
    accuracyMeters: 10,
  );
}

class _StatefulMapProbe extends StatefulWidget {
  const _StatefulMapProbe({super.key});

  @override
  State<_StatefulMapProbe> createState() => _StatefulMapProbeState();
}

class _StatefulMapProbeState extends State<_StatefulMapProbe> {
  static int initCount = 0;

  @override
  void initState() {
    super.initState();
    initCount++;
  }

  @override
  Widget build(BuildContext context) => const Center(child: Text('MapProbe'));
}

Challenge _challenge(int id, String title, String prompt) => Challenge(
  id: id,
  heritageSiteId: 1,
  title: title,
  prompt: prompt,
  type: ChallengeType.quiz,
  difficulty: 1,
  xpReward: 50,
  orderIndex: id,
  isActive: true,
);

void main() {
  testWidgets(
    'ExploreScreen preserves map state across parent rebuilds and text typing',
    (tester) async {
      _StatefulMapProbeState.initCount = 0;
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      final service = _StabilityFakeService(
        sites: [
          HeritageSite(
            id: 1,
            name: 'Qutub Minar',
            slug: 'qutub-minar',
            description: 'Monument',
            city: 'Delhi',
            state: 'Delhi',
            country: 'India',
            latitude: 28.5245,
            longitude: 77.1855,
            geofenceRadiusMeters: 150,
            category: 'monument',
            isActive: true,
            isVerified: true,
          ),
        ],
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: StatefulBuilder(
            builder: (context, setParentState) {
              return Scaffold(
                body: Column(
                  children: [
                    TextField(
                      controller: controller,
                      onChanged: (_) => setParentState(() {}),
                    ),
                    Expanded(
                      child: MediaQuery.removeViewInsets(
                        context: context,
                        removeBottom: true,
                        child: ExploreScreen(
                          service: service,
                          locationService: const _FakeLocationService(),
                          mapBuilder: (_, _, _, _) => const _StatefulMapProbe(
                            key: ValueKey('map-probe'),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(_StatefulMapProbeState.initCount, 1);

      await tester.enterText(find.byType(TextField).first, 'typing room code');
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'more typing');
      await tester.pumpAndSettle();

      expect(_StatefulMapProbeState.initCount, 1);
    },
  );

  testWidgets(
    'Quiz advances on correct and incorrect answers and shows completion screen',
    (tester) async {
      final q1 = _challenge(1, 'Q1 Title', 'First question?');
      final q2 = _challenge(2, 'Q2 Title', 'Second question?');
      var calls = 0;

      final service = _StabilityFakeService(
        challenges: [q1, q2],
        onSubmitAnswer: (challengeId, answer) async {
          calls++;
          final ok = challengeId == 1;
          return ChallengeSubmission(
            id: calls,
            challengeId: challengeId,
            userProfileId: 1,
            answerText: answer,
            verificationStatus: ok
                ? SubmissionStatus.approved
                : SubmissionStatus.rejected,
            verificationNotes: ok
                ? 'Answer verified on server.'
                : 'Submitted answer does not match.',
            xpAwarded: ok ? 50 : 0,
            submittedAt: DateTime.utc(2026, 1, 1),
            verifiedAt: DateTime.utc(2026, 1, 1),
          );
        },
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: ChallengeDetailScreen(
            service: service,
            challenge: q1,
            challenges: [q1, q2],
            autoAdvanceDelay: const Duration(milliseconds: 200),
          ),
        ),
      );

      expect(find.text('Question 1 of 2'), findsOneWidget);
      expect(find.text('First question?'), findsOneWidget);

      await tester.enterText(find.byType(TextField).first, 'Aibak');
      await tester.tap(find.text('Submit Attempt'));
      await tester.pump();
      expect(find.text('APPROVED'), findsOneWidget);
      expect(find.text('+50 XP'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();

      expect(find.text('Question 2 of 2'), findsOneWidget);
      expect(find.text('Second question?'), findsOneWidget);

      await tester.enterText(find.byType(TextField).first, 'Wrong');
      await tester.tap(find.text('Submit Attempt'));
      await tester.pump();
      expect(find.text('REJECTED'), findsOneWidget);
      expect(find.text('+0 XP'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();

      expect(find.text('All Questions Answered!'), findsOneWidget);
      expect(find.textContaining('Answered: 2'), findsOneWidget);
      expect(find.textContaining('Earned: +50 XP'), findsOneWidget);

      await tester.tap(find.text('Review / Retry (No Extra XP)'));
      await tester.pumpAndSettle();
      expect(find.text('Question 1 of 2'), findsOneWidget);
    },
  );

  testWidgets(
    'Quiz prevents duplicate in-flight submission and does not advance on network error',
    (tester) async {
      final q1 = _challenge(1, 'Q1', 'First question?');
      final q2 = _challenge(2, 'Q2', 'Second question?');
      final completer = Completer<ChallengeSubmission>();
      var callCount = 0;

      final service = _StabilityFakeService(
        challenges: [q1, q2],
        onSubmitAnswer: (_, _) {
          callCount++;
          return completer.future;
        },
      );

      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: ChallengeDetailScreen(
            service: service,
            challenge: q1,
            challenges: [q1, q2],
            autoAdvanceDelay: const Duration(milliseconds: 200),
          ),
        ),
      );

      await tester.enterText(find.byType(TextField).first, 'Test');
      await tester.tap(find.text('Submit Attempt'));
      await tester.pump();
      // Second tap while submitting must be ignored.
      await tester.tap(find.text('Submitting...'));
      await tester.pump();
      expect(callCount, 1);

      completer.completeError(Exception('Network offline'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Network offline'), findsOneWidget);
      expect(find.text('Question 1 of 2'), findsOneWidget);
      expect(find.text('First question?'), findsOneWidget);
    },
  );

  testWidgets(
    'ExpeditionRoomScreen enforces host controls and handles stream events',
    (tester) async {
      final controller = StreamController<ExpeditionEvent>.broadcast();
      addTearDown(controller.close);

      final hostProfile = UserProfile(
        id: 1,
        authUserId: UuidValue.fromString(
          '00000000-0000-0000-0000-000000000001',
        ),
        username: 'host_user',
        displayName: 'Host User',
        createdAt: DateTime.utc(2026, 1, 1),
        updatedAt: DateTime.utc(2026, 1, 1),
      );
      final memberProfile = UserProfile(
        id: 2,
        authUserId: UuidValue.fromString(
          '00000000-0000-0000-0000-000000000002',
        ),
        username: 'guest_user',
        displayName: 'Guest User',
        createdAt: DateTime.utc(2026, 1, 1),
        updatedAt: DateTime.utc(2026, 1, 1),
      );

      final details = ExpeditionDetails(
        expedition: Expedition(
          id: 10,
          roomCode: 'ABC123',
          title: 'Delhi Heritage Walk',
          heritageSiteId: 1,
          hostId: 1,
          status: ExpeditionStatus.lobby,
          maxMembers: 6,
          isPublic: true,
          createdAt: DateTime.utc(2026, 1, 1),
          updatedAt: DateTime.utc(2026, 1, 1),
        ),
        members: [
          ExpeditionMemberInfo(
            id: 1,
            expeditionId: 10,
            userProfileId: 1,
            username: 'host_user',
            displayName: 'Host User',
            role: ExpeditionMemberRole.host,
            isActive: true,
            score: 0,
            joinedAt: DateTime.utc(2026, 1, 1),
          ),
        ],
      );

      // Non-host sees waiting message, not Start Expedition.
      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: ExpeditionRoomScreen(
            service: _StabilityFakeService(
              profile: memberProfile,
              expeditionStream: controller.stream,
            ),
            initialDetails: details,
            locationService: const _FakeLocationService(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Waiting for host to start...'), findsOneWidget);
      expect(find.text('Start Expedition'), findsNothing);

      // Broadcast host start + teammate location update.
      controller.add(
        ExpeditionEvent(
          type: ExpeditionEventType.statusChanged,
          expeditionId: 10,
          status: ExpeditionStatus.active,
          timestamp: DateTime.utc(2026, 1, 1),
        ),
      );
      controller.add(
        ExpeditionEvent(
          type: ExpeditionEventType.locationUpdated,
          expeditionId: 10,
          userProfileId: 1,
          username: 'host_user',
          latitude: 28.5245,
          longitude: 77.1855,
          timestamp: DateTime.now().toUtc(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('ACTIVE'), findsOneWidget);
      expect(
        find.textContaining('host_user: 28.52450, 77.18550'),
        findsOneWidget,
      );

      // Host view sees Start Expedition button.
      await tester.pumpWidget(
        MaterialApp(
          theme: AnveshanTheme.buildDarkTheme(),
          home: ExpeditionRoomScreen(
            key: UniqueKey(),
            service: _StabilityFakeService(
              profile: hostProfile,
              expeditionStream: controller.stream,
            ),
            initialDetails: details,
            locationService: const _FakeLocationService(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Start Expedition'), findsOneWidget);
    },
  );
}
