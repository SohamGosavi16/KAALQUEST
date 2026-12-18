import 'package:aneshannnn_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('ANVESHAN Phase 3 authentication & authorization', (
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

    test(
      'ensureMyProfile creates profile + progress once (idempotent)',
      () async {
        final authed = await createAuthedSession();

        final first = await endpoints.player.ensureMyProfile(authed);
        final second = await endpoints.player.ensureMyProfile(authed);

        expect(first.id, second.id);
        expect(first.authUserId, second.authUserId);

        final progress = await endpoints.player.getMyProgress(authed);
        expect(progress.totalXp, 0);
        expect(progress.level, 1);
        expect(progress.rankTitle, 'Novice Explorer');
      },
    );

    test('unauthenticated access to protected endpoints is rejected', () async {
      await expectLater(
        () => endpoints.player.getMyProfile(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.player.ensureMyProfile(sessionBuilder),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.challenge.getChallengesForSite(sessionBuilder, 1),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
      await expectLater(
        () => endpoints.expedition.getExpeditionDetails(sessionBuilder, 1),
        throwsA(isA<ServerpodUnauthenticatedException>()),
      );
    });

    test('public heritage discovery remains accessible without auth', () async {
      final results = await endpoints.heritage.findNearby(
        sessionBuilder,
        latitude: 28.5245,
        longitude: 77.1855,
        radiusMeters: 5000.0,
        limit: 10,
      );
      expect(results, isA<List<NearbyHeritageSite>>());
    });

    test('player can only update their own profile', () async {
      final userA = await createAuthedSession();
      final userB = await createAuthedSession();

      final profileA = await endpoints.player.initializeProfile(
        userA,
        username: 'user_alpha',
        displayName: 'Alpha',
        preferredLanguage: 'en',
      );
      final profileB = await endpoints.player.initializeProfile(
        userB,
        username: 'user_beta',
        displayName: 'Beta',
        preferredLanguage: 'en',
      );

      final updatedA = await endpoints.player.updateProfile(
        userA,
        displayName: 'Alpha Updated',
      );
      expect(updatedA.id, profileA.id);
      expect(updatedA.displayName, 'Alpha Updated');

      final fetchedB = await endpoints.player.getMyProfile(userB);
      expect(fetchedB?.id, profileB.id);
      expect(fetchedB?.displayName, 'Beta');
    });

    test('duplicate username registration is rejected', () async {
      final userA = await createAuthedSession();
      final userB = await createAuthedSession();

      await endpoints.player.initializeProfile(
        userA,
        username: 'unique_explorer',
        displayName: 'First',
        preferredLanguage: 'en',
      );

      await expectLater(
        () => endpoints.player.initializeProfile(
          userB,
          username: 'unique_explorer',
          displayName: 'Second',
          preferredLanguage: 'en',
        ),
        throwsA(isA<StateError>()),
      );
    });
  });

  // EmailIdp.login opens an internal rate-limiter transaction, which requires
  // rollbackDatabase: RollbackDatabase.disabled under Serverpod test tools.
  withServerpod(
    'ANVESHAN real Argon2id email/password auth',
    rollbackDatabase: RollbackDatabase.disabled,
    (sessionBuilder, endpoints) {
      test(
        'real Argon2id email/password registration and login against PostgreSQL',
        () async {
          final session = sessionBuilder.build();
          AuthServices.set(
            tokenManagerBuilders: [
              JwtConfig(
                refreshTokenHashPepper: 'test-refresh-pepper-0123456789abcdef',
                algorithm: JwtAlgorithm.hmacSha512(
                  SecretKey(
                    'test-hmac-secret-0123456789abcdef0123456789abcdef',
                  ),
                ),
              ),
            ],
            identityProviderBuilders: [
              EmailIdpConfig(
                secretHashPepper: 'test-email-pepper-0123456789abcdef',
              ),
            ],
          );

          final authUser = await AuthServices.instance.authUsers.create(
            session,
          );
          const email = 'argon2_real@anveshan.test';
          const password = 'StrongPassword123!';

          await AuthServices.instance.emailIdp.admin.createEmailAuthentication(
            session,
            authUserId: authUser.id,
            email: email,
            password: password,
          );

          final loginResult = await endpoints.emailIdp.login(
            sessionBuilder,
            email: email,
            password: password,
          );
          expect(loginResult.token, isNotEmpty);
          expect(loginResult.authUserId, authUser.id);

          await expectLater(
            () => endpoints.emailIdp.login(
              sessionBuilder,
              email: email,
              password: 'WrongPassword!',
            ),
            throwsA(isA<EmailAccountLoginException>()),
          );
        },
      );
    },
  );
}
