import 'package:aneshannnn/client.dart';
import 'package:aneshannnn/services/location_service.dart';
import 'package:aneshannnn/services/location_service_stub.dart' as stub;
import 'package:aneshannnn/theme/anveshan_theme.dart';
import 'package:aneshannnn/widgets/anveshan_widgets.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
    'Web fallback stub returns unsupported and never emits fake GPS',
    () async {
      expect(
        await stub.ensureForegroundPermissionImpl(),
        LocationAccessStatus.unsupported,
      );
      expect(await stub.watchPositionImpl().toList(), isEmpty);
      await expectLater(
        stub.getCurrentPositionImpl(),
        throwsA(isA<UnsupportedError>()),
      );
    },
  );

  test('resolveServerUrl normalizes trailing slash', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final url = await resolveServerUrl();
    expect(url, endsWith('/'));
    expect(Uri.tryParse(url), isNotNull);
  });

  testWidgets('Anveshan theme and widgets render error/retry states cleanly', (
    tester,
  ) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AnveshanTheme.buildDarkTheme(),
        home: Scaffold(
          body: Column(
            children: [
              const GoldCard(
                highlight: true,
                child: StatusBadge(
                  label: 'LIVE',
                  color: AnveshanTheme.success,
                ),
              ),
              AnveshanErrorView(
                message: 'Network timeout',
                onRetry: () => retried = true,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('LIVE'), findsOneWidget);
    expect(find.text('Network timeout'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(retried, isTrue);
  });
}
