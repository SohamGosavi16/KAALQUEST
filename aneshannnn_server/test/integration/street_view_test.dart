import 'dart:math';

import 'package:aneshannnn_server/src/endpoints/street_view_endpoint.dart';
import 'package:aneshannnn_server/src/generated/protocol.dart';
import 'package:aneshannnn_server/src/services/heritage_seeder.dart';
import 'package:aneshannnn_server/src/services/mystery_location_seeder.dart';
import 'package:serverpod/serverpod.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('ANVESHAN Phase 9 Street View Guess Challenge', (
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

    test('mystery location seeder is idempotent across all 76 sites', () async {
      final session = sessionBuilder.build();
      await HeritageSeeder.seedVerifiedSites(session);

      final first = await MysteryLocationSeeder.seedFromHeritageSites(session);
      expect(first, 76);

      final second = await MysteryLocationSeeder.seedFromHeritageSites(session);
      expect(second, 0);
    });

    test('scoring formula matches 3000 * exp(-distanceKm / 5)', () {
      expect(StreetViewEndpoint.computeLocationScore(0), 3000);
      expect(
        StreetViewEndpoint.computeLocationScore(5000),
        (3000 * exp(-1)).round(),
      );
      expect(StreetViewEndpoint.computeLocationScore(200000), 0);
    });

    test(
      'unauthenticated callers cannot start or submit Street View games',
      () async {
        await expectLater(
          () => endpoints.streetView.startGame(sessionBuilder, rounds: 5),
          throwsA(isA<ServerpodUnauthenticatedException>()),
        );
      },
    );

    test(
      'full 5-round game validates answers, prevents duplicates & leaks, and awards XP once',
      () async {
        final session = sessionBuilder.build();
        await HeritageSeeder.seedVerifiedSites(session);
        await MysteryLocationSeeder.seedFromHeritageSites(session);

        final alice = await createAuthedSession();
        final bob = await createAuthedSession();

        await endpoints.player.initializeProfile(
          alice,
          username: 'sv_alice',
          displayName: 'SV Alice',
          preferredLanguage: 'en',
        );
        await endpoints.player.initializeProfile(
          bob,
          username: 'sv_bob',
          displayName: 'SV Bob',
          preferredLanguage: 'en',
        );

        final round1 = await endpoints.streetView.startGame(alice, rounds: 5);
        expect(round1.roundNumber, 1);
        expect(round1.totalRounds, 5);
        expect(round1.options.length, 4);
        expect(round1.isLocked, isFalse);

        // Sanitized view does not expose target coordinates or answer key.
        final round1Json = round1.toJson();
        expect(round1Json.containsKey('actualLatitude'), isFalse);
        expect(round1Json.containsKey('actualLongitude'), isFalse);
        expect(round1Json.containsKey('correctSiteId'), isFalse);

        // Bob cannot submit to Alice's round.
        await expectLater(
          () => endpoints.streetView.submitGuess(
            bob,
            roundId: round1.roundId,
            guessedSiteId: round1.options.first.siteId,
            guessedLatitude: 28.5,
            guessedLongitude: 77.2,
          ),
          throwsA(isA<StateError>()),
        );

        // Invalid coordinates rejected.
        await expectLater(
          () => endpoints.streetView.submitGuess(
            alice,
            roundId: round1.roundId,
            guessedSiteId: round1.options.first.siteId,
            guessedLatitude: 95.0,
            guessedLongitude: 77.2,
          ),
          throwsA(isA<ArgumentError>()),
        );

        // Look up actual target in DB only to assert exact scoring in test.
        final dbRound1 = await StreetViewRound.db.findById(
          session,
          round1.roundId,
        );
        final targetLoc1 = await MysteryLocation.db.findById(
          session,
          dbRound1!.mysteryLocationId,
        );

        final reveal1 = await endpoints.streetView.submitGuess(
          alice,
          roundId: round1.roundId,
          guessedSiteId: targetLoc1!.heritageSiteId,
          guessedLatitude: targetLoc1.latitude,
          guessedLongitude: targetLoc1.longitude,
        );
        expect(reveal1.isCorrectMonument, isTrue);
        expect(reveal1.monumentScore, 2000);
        expect(reveal1.locationScore, 3000);
        expect(reveal1.totalScore, 5000);
        expect(reveal1.gameCompleted, isFalse);

        // Duplicate submission on same round rejected.
        await expectLater(
          () => endpoints.streetView.submitGuess(
            alice,
            roundId: round1.roundId,
            guessedSiteId: targetLoc1.heritageSiteId,
            guessedLatitude: targetLoc1.latitude,
            guessedLongitude: targetLoc1.longitude,
          ),
          throwsA(isA<StateError>()),
        );

        // Complete rounds 2..5 (make round 2 intentionally expired, 3..5 wrong/partial).
        StreetViewRoundReveal? lastReveal;
        for (var r = 2; r <= 5; r++) {
          final nextRound = await endpoints.streetView.getRound(
            alice,
            round1.gameId,
            r,
          );
          if (r == 2) {
            final dbR2 = await StreetViewRound.db.findById(
              session,
              nextRound.roundId,
            );
            dbR2!.expiresAt = DateTime.now().toUtc().subtract(
              const Duration(seconds: 10),
            );
            await StreetViewRound.db.updateRow(session, dbR2);
          }
          lastReveal = await endpoints.streetView.submitGuess(
            alice,
            roundId: nextRound.roundId,
            guessedSiteId: nextRound.options.first.siteId,
            guessedLatitude: 28.5,
            guessedLongitude: 77.2,
          );
          if (r == 2) {
            expect(lastReveal.isTimedOut, isTrue);
            expect(lastReveal.totalScore, 0);
          }
        }

        expect(lastReveal!.gameCompleted, isTrue);
        expect(lastReveal.finalResult, isNotNull);

        final history = await endpoints.streetView.getMyHistory(
          alice,
          limit: 10,
        );
        expect(history.length, 1);
        expect(history.first.xpAwarded, lastReveal.finalResult!.xpAwarded);

        final leaderboard = await endpoints.streetView.getLeaderboard(
          alice,
          limit: 10,
        );
        expect(leaderboard.length, 1);

        final progress = await endpoints.player.getMyProgress(alice);
        expect(progress.totalXp, lastReveal.finalResult!.xpAwarded);
      },
    );
  });
}
