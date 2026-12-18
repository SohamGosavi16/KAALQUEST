// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import 'client.dart';
import 'screens/home_shell.dart';
import 'screens/sign_in_screen.dart';
import 'theme/anveshan_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KAALQUEST',
      debugShowCheckedModeBanner: false,
      theme: AnveshanTheme.buildDarkTheme(),
      darkTheme: AnveshanTheme.buildDarkTheme(),
      themeMode: ThemeMode.dark,
      home: const _AuthGate(),
    );
  }
}

class _AuthGate extends StatelessWidget {
  const _AuthGate();

  @override
  Widget build(BuildContext context) {
    return SignInScreen(
      child: HomeShell(
        onSignOut: () async {
          await client.auth.signOutDevice();
        },
      ),
    );
  }
}
