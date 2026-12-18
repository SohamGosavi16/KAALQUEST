import 'package:aneshannnn_client/aneshannnn_client.dart';
import 'package:flutter/foundation.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

// When you are running the app on a physical device, set SERVER_URL to your
// laptop's LAN IPv4 address (found via `ipconfig` on Windows):
// `flutter run --dart-define=SERVER_URL=http://<LAN_IP>:8080/`
//
// On an Android emulator without SERVER_URL, localhost is automatically
// mapped to 10.0.2.2 (the host machine loopback alias).
Future<String> resolveServerUrl() async {
  const envUrl = String.fromEnvironment('SERVER_URL');
  var raw = envUrl.isNotEmpty ? envUrl : await getServerUrl();

  if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
    final uri = Uri.tryParse(raw);
    if (uri != null && (uri.host == 'localhost' || uri.host == '127.0.0.1')) {
      raw = uri.replace(host: '10.0.2.2').toString();
    }
  }
  return raw.endsWith('/') ? raw : '$raw/';
}

/// Sets up a global client object that can be used to talk to the server from
/// anywhere in our app.
late final Client client;

Future<void> initializeClient() async {
  client = Client(await resolveServerUrl())
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  await client.auth.initialize();
}
