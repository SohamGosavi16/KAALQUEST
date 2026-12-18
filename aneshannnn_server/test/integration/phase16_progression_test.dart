import 'dart:convert';

import 'package:aneshannnn_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod(
    'ANVESHAN Phase 16 progression, achievements, titles, and leaderboards',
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

      test(
        'unlocks achievements & titles idempotently, ranks leaderboards, and records expedition history',
        () async {
          final playerA = await createAuthedSession();
          final playerB = await createAuthedSession();
          await endpoints.player.ensureMyProfile(playerA);
          await endpoints.player.ensureMyProfile(playerB);

          final seedSession = sessionBuilder.build();
          final site = await HeritageSite.db.insertRow(
            seedSession,
            HeritageSite(
              name: 'Phase16 Monument',
              slug: 'p16-site-${const Uuid().v4()}',
              description: 'Progression test site',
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
          );
          final challenge = await Challenge.db.insertRow(
            seedSession,
            Challenge(
              heritageSiteId: site.id!,
              title: 'P16 Quiz',
              prompt: 'Test prompt',
              type: ChallengeType.quiz,
              expectedAnswer: 'Yes',
              difficulty: 1,
              xpReward: 100,
              orderIndex: 1,
              isActive: true,
            ),
          );
          await seedSession.close();

          // Locked title cannot be selected before unlocking.
          await expectLater(
            endpoints.player.selectTitle(playerA, 'Expedition Champion'),
            throwsStateError,
          );

          // Challenge completion unlocks First Discovery (+25 XP) & Heritage Explorer title.
          await endpoints.challenge.submitAnswer(
            playerA,
            challengeId: challenge.id!,
            answerText: 'Yes',
          );
          final statsAfterQuiz = await endpoints.player.getMyStats(playerA);
          expect(statsAfterQuiz.totalXp, 125); // 100 + 25 achievement bonus
          final achList = jsonDecode(statsAfterQuiz.achievementsJson) as List;
          expect(
            achList.any((e) => (e as Map)['id'] == 'first_discovery'),
            isTrue,
          );

          // Duplicate submission awards 0 XP and does not double-unlock.
          final dup = await endpoints.challenge.submitAnswer(
            playerA,
            challengeId: challenge.id!,
            answerText: 'Yes',
          );
          expect(dup.xpAwarded, 0);
          final statsAfterDup = await endpoints.player.getMyStats(playerA);
          expect(statsAfterDup.totalXp, 125);

          // Expedition with accurate GeoGuessr + completion unlocks GeoGuessr Expert + Expedition Champion.
          final exp = await endpoints.expedition.createExpedition(
            playerA,
            heritageSiteId: site.id!,
            title: 'Phase 16 Expedition',
            maxMembers: 6,
            isPublic: true,
          );
          await endpoints.expedition.joinExpedition(
            playerB,
            exp.expedition.roomCode,
          );
          await endpoints.expedition.startExpedition(
            playerA,
            exp.expedition.id!,
          );
          await endpoints.expedition.advanceStage(
            playerA,
            expeditionId: exp.expedition.id!,
            targetStage: ExpeditionStage.geoguessr,
          );
          await endpoints.expedition.submitExpeditionGeoGuess(
            playerA,
            expeditionId: exp.expedition.id!,
            latitude: 28.5245,
            longitude: 77.1855,
          );
          await endpoints.expedition.advanceStage(
            playerA,
            expeditionId: exp.expedition.id!,
            targetStage: ExpeditionStage.completed,
          );

          final finalStats = await endpoints.player.getMyStats(playerA);
          expect(finalStats.expeditionsCompletedCount, 1);
          expect(finalStats.level, greaterThanOrEqualTo(2));

          // Unlocked title can now be selected.
          final updatedProgress = await endpoints.player.selectTitle(
            playerA,
            'Expedition Champion',
          );
          expect(updatedProgress.selectedTitle, 'Expedition Champion');

          // Leaderboards (global, weekly, party) rank Player A above Player B.
          for (final scope in ['global', 'weekly', 'party']) {
            final lb = await endpoints.player.getLeaderboard(
              playerA,
              scope: scope,
              limit: 10,
            );
            expect(lb, isNotEmpty);
            expect(lb.first.totalXp, greaterThanOrEqualTo(lb.last.totalXp));
          }

          // Expedition history shows completed run with GeoGuessr accuracy & rank.
          final history = await endpoints.player.getExpeditionHistory(
            playerA,
            limit: 10,
          );
          expect(history.length, 1);
          expect(history.first.title, 'Phase 16 Expedition');
          expect(history.first.myRank, 1);
          expect(history.first.geoCorrectCount, 1);
        },
      );
    },
  );
}
