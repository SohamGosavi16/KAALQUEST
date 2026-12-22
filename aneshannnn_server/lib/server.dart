import 'dart:io';

import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';
import 'package:serverpod_cloud_storage/serverpod_cloud_storage.dart';

import 'src/cache_busting.dart';
import 'src/generated/serverpod.dart';
import 'src/services/challenge_seeder.dart';
import 'src/services/gmail_smtp_service.dart';
import 'src/services/heritage_deduplication_service.dart';
import 'src/services/heritage_seeder.dart';
import 'src/services/historical_fact_seeder.dart';
import 'src/services/mystery_location_seeder.dart';
import 'src/services/unesco_global_seeder.dart';
import 'src/services/unesco_quiz_seeder.dart';
import 'src/web/routes/app_config_route.dart';
import 'src/web/routes/image_proxy_route.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod. The generated Serverpod class is already connected
  // with your project's generated code.
  final pod = Serverpod(args);

  const emailService = GmailSmtpService();

  final useCloudEmailService =
      pod.runMode == ServerpodRunMode.production ||
      pod.runMode == ServerpodRunMode.staging;

  // Initialize authentication services for the server.
  // Token managers will be used to validate and issue authentication keys,
  // and the identity providers will be the authentication options available for users.
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      // Use JWT for authentication keys towards the server.
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      if (useCloudEmailService)
        // Serverpod Cloud blocks outbound SMTP (port 587), so staging/production
        // must send verification emails over HTTPS via Serverpod Cloud Email.
        ServerpodCloudEmailIdpConfig(
          appDisplayName: 'KAALQUEST',
          runMode: pod.runMode,
        )
      else
        // Preserve local development Gmail SMTP delivery.
        EmailIdpConfigFromPasswords(
          sendRegistrationVerificationCode:
              (
                session, {
                required email,
                required accountRequestId,
                required verificationCode,
                required transaction,
              }) async {
                await emailService.sendVerificationEmail(
                  session,
                  recipientEmail: email,
                  verificationCode: verificationCode,
                  kind: VerificationEmailKind.registration,
                );
              },
          sendPasswordResetVerificationCode:
              (
                session, {
                required email,
                required passwordResetRequestId,
                required verificationCode,
                required transaction,
              }) async {
                await emailService.sendVerificationEmail(
                  session,
                  recipientEmail: email,
                  verificationCode: verificationCode,
                  kind: VerificationEmailKind.passwordReset,
                );
              },
          sendOtpLoginVerificationCode:
              (
                session, {
                required email,
                required otpLoginRequestId,
                required verificationCode,
                required transaction,
              }) async {
                await emailService.sendVerificationEmail(
                  session,
                  recipientEmail: email,
                  verificationCode: verificationCode,
                  kind: VerificationEmailKind.otpLogin,
                );
              },
        ),
    ],
  );

  // Serve all files in the web/static relative directory under /web.
  // These are used by the default web page.
  pod.webServer.addRoute(
    StaticRoute.withCacheBusting(cacheBustingConfig),
    cacheBustingConfig.mountPrefix,
  );

  // Setup the app config route.
  // We build this configuration based on the servers api url and serve it to
  // the flutter app.
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/assets/assets/config.json',
  );

  // Secure HTTPS image proxy for Flutter Web (primarily for UNESCO images
  // that omit CORS headers). Registered before FlutterRoute so the SPA
  // fallback never shadows it.
  pod.webServer.addRoute(
    ImageProxyRoute(),
    '/image-proxy',
  );

  // Checks if the flutter web app has been built and serves it if it has.
  final appDir = Directory(Uri(path: 'web/app').toFilePath());
  if (appDir.existsSync()) {
    // Serve the flutter web app under /.
    pod.webServer.addRoute(
      FlutterRoute(
        appDir,
        // If building the Flutter app with WASM, set the below parameter to
        // true and add the --wasm flag to the flutter build command.
        enableWasmHeaders: false,
      ),
      '/',
    );
  } else {
    // If the flutter web app has not been built, serve the build app page.
    final defaultRoute = StaticRoute.file(
      File(
        Uri(path: 'web/pages/build_flutter_app.html').toFilePath(),
      ),
    );

    pod.webServer.addMiddleware(
      FallbackMiddleware(
        fallback: defaultRoute,
        on: (response) => response.statusCode == 404,
      ).call,
      '/',
    );

    pod.webServer.addRoute(
      defaultRoute,
      '/**',
    );
  }

  // Configure cloud storage.
  // This setup works with Serverpod Cloud without extra configuration.
  // If you want to use a custom provider for cloud storage, replace these
  // with your preferred provider.
  pod.addCloudStorage(
    await ServerpodCloudProvider.private(
      fallback: () => DatabaseCloudStorage('private'),
    ),
  );
  pod.addCloudStorage(
    await ServerpodCloudProvider.public(
      fallback: () => DatabaseCloudStorage('public'),
    ),
  );

  // Start the server.
  await pod.start();

  // Idempotently seed initial verified heritage sites, challenges, and
  // Street View mystery locations on startup.
  final seedSession = await pod.createSession(enableLogging: false);
  try {
    await HeritageSeeder.seedVerifiedSites(seedSession);
    await UnescoGlobalSeeder.seedFromFile(seedSession);
    await HeritageDeduplicationService.reconcileDuplicates(seedSession);
    await ChallengeSeeder.seedChallenges(seedSession);
    await UnescoQuizSeeder.seedGlobalUnescoChallenges(seedSession);
    await HistoricalFactSeeder.seedRegionalFacts(seedSession);
    await MysteryLocationSeeder.seedFromHeritageSites(
      seedSession,
      fetchRemoteImagery: false,
    );
  } finally {
    await seedSession.close();
  }
}
