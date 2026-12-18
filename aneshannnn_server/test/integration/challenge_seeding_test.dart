import 'package:aneshannnn_server/src/generated/protocol.dart';
import 'package:aneshannnn_server/src/services/challenge_seeder.dart';
import 'package:aneshannnn_server/src/services/heritage_seeder.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('ANVESHAN heritage-site challenge seeding', (
    sessionBuilder,
    endpoints,
  ) {
    Future<TestSessionBuilder> createAuthedSession() async {
      final authUserId = const Uuid().v4obj();
      final session = sessionBuilder.build();
      await session.db.unsafeSimpleExecute(
        'INSERT INTO serverpod_auth_core_user ("id", "createdAt", "scopeNames", "blocked") '
        "VALUES ('$authUserId', now(), '[]', false)",
      );
      return sessionBuilder.copyWith(
        authentication: AuthenticationOverride.authenticationInfo(
          authUserId.toString(),
          {},
        ),
      );
    }

    test('seeds at least 3 challenges per site idempotently', () async {
      final session = sessionBuilder.build();
      await HeritageSeeder.seedVerifiedSites(session);

      final first = await ChallengeSeeder.seedChallenges(session);
      expect(first, 228);

      final second = await ChallengeSeeder.seedChallenges(session);
      expect(second, 0);

      final player = await createAuthedSession();
      await endpoints.player.initializeProfile(
        player,
        username: 'chal_tester',
        displayName: 'Challenge Tester',
        preferredLanguage: 'en',
      );

      final sites = await endpoints.heritage.listActiveSites(
        sessionBuilder,
        limit: 200,
      );
      expect(sites.length, 76);

      for (final site in sites) {
        final siteChallenges = await endpoints.challenge.getChallengesForSite(
          player,
          site.id!,
        );
        expect(siteChallenges.length, greaterThanOrEqualTo(3));
        expect(
          siteChallenges.every((c) => c.heritageSiteId == site.id),
          isTrue,
        );
        expect(
          siteChallenges.every((c) => c.expectedAnswer == null),
          isTrue,
        );
      }
    });

    test('seeded quiz answer validates and prevents duplicate XP', () async {
      final session = sessionBuilder.build();
      await HeritageSeeder.seedVerifiedSites(session);
      await ChallengeSeeder.seedChallenges(session);

      final player = await createAuthedSession();
      await endpoints.player.initializeProfile(
        player,
        username: 'chal_xp_tester',
        displayName: 'Challenge XP Tester',
        preferredLanguage: 'en',
      );

      final sites = await endpoints.heritage.listActiveSites(
        sessionBuilder,
        limit: 200,
      );
      final qutub = sites.firstWhere((s) => s.slug == 'qutub-minar');
      final qutubChallenges = await endpoints.challenge.getChallengesForSite(
        player,
        qutub.id!,
      );
      final founderQuiz = qutubChallenges.firstWhere(
        (c) => c.title == 'Founder of Qutub Minar',
      );

      final firstAttempt = await endpoints.challenge.submitAnswer(
        player,
        challengeId: founderQuiz.id!,
        answerText: 'Qutb ud-Din Aibak',
      );
      expect(firstAttempt.verificationStatus, SubmissionStatus.approved);
      expect(firstAttempt.xpAwarded, 50);

      final duplicateAttempt = await endpoints.challenge.submitAnswer(
        player,
        challengeId: founderQuiz.id!,
        answerText: 'Qutb ud-Din Aibak',
      );
      expect(duplicateAttempt.verificationStatus, SubmissionStatus.approved);
      expect(duplicateAttempt.xpAwarded, 0);

      final progress = await endpoints.player.getMyProgress(player);
      expect(progress.totalXp, 75); // 50 + 25 First Discovery bonus
    });
  });
}
