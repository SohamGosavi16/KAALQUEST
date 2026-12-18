import 'package:aneshannnn_server/src/services/gmail_smtp_service.dart';
import 'package:test/test.dart';

import '../integration/test_tools/serverpod_test_tools.dart';

void main() {
  group('GmailSmtpService templates', () {
    test(
      'builds branded plain-text and HTML bodies for all verification kinds',
      () {
        for (final kind in VerificationEmailKind.values) {
          final text = GmailSmtpService.buildPlainTextBody(
            kind: kind,
            verificationCode: '849201',
            expiresInMinutes: 15,
          );
          final html = GmailSmtpService.buildHtmlBody(
            kind: kind,
            verificationCode: '849201',
            expiresInMinutes: 15,
          );

          expect(text, contains('KAALQUEST'));
          expect(text, contains('849201'));
          expect(text, contains('15 minutes'));

          expect(html, contains('KAALQUEST'));
          expect(html, contains('849201'));
          expect(html, contains('15 minutes'));
        }
      },
    );

    test('HTML body escapes special characters in code', () {
      final html = GmailSmtpService.buildHtmlBody(
        kind: VerificationEmailKind.registration,
        verificationCode: '<script>123</script>',
        expiresInMinutes: 15,
      );
      expect(html, isNot(contains('<script>')));
      expect(html, contains('&lt;script&gt;123&lt;&#47;script&gt;'));
    });
  });

  withServerpod('GmailSmtpService credential validation', (
    sessionBuilder,
    endpoints,
  ) {
    test(
      'throws GmailSmtpException when SMTP credentials are not configured',
      () async {
        final session = sessionBuilder.build();
        const service = GmailSmtpService();

        await expectLater(
          () => service.sendVerificationEmail(
            session,
            recipientEmail: 'player@example.com',
            verificationCode: '123456',
            kind: VerificationEmailKind.registration,
          ),
          throwsA(isA<GmailSmtpException>()),
        );
      },
    );
  });
}
