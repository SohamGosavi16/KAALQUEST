import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

/// SMTP delivery exception without exposing secrets or verification codes.
class GmailSmtpException implements Exception {
  final String message;
  final int? statusCode;

  const GmailSmtpException(this.message, {this.statusCode});

  @override
  String toString() => statusCode == null
      ? 'GmailSmtpException: $message'
      : 'GmailSmtpException ($statusCode): $message';
}

/// Purpose of the outgoing ANVESHAN verification email.
enum VerificationEmailKind {
  registration,
  passwordReset,
  otpLogin,
}

/// Sends ANVESHAN verification emails over Gmail SMTP (smtp.gmail.com:587, STARTTLS).
class GmailSmtpService {
  static const String smtpHost = 'smtp.gmail.com';
  static const int smtpPort = 587;

  const GmailSmtpService();

  /// Sends a verification email for [kind] to [recipientEmail] with [code].
  Future<void> sendVerificationEmail(
    Session session, {
    required String recipientEmail,
    required String verificationCode,
    required VerificationEmailKind kind,
    Duration expiresIn = const Duration(minutes: 15),
  }) async {
    final creds = _resolveCredentials(session);
    final subject = _subjectFor(kind);
    final minutes = expiresIn.inMinutes.clamp(1, 1440);
    final textBody = buildPlainTextBody(
      kind: kind,
      verificationCode: verificationCode,
      expiresInMinutes: minutes,
    );
    final htmlBody = buildHtmlBody(
      kind: kind,
      verificationCode: verificationCode,
      expiresInMinutes: minutes,
    );

    try {
      await _sendOverStartTls(
        username: creds.username,
        appPassword: creds.appPassword,
        recipientEmail: recipientEmail.trim(),
        subject: subject,
        textBody: textBody,
        htmlBody: htmlBody,
      );
      session.log(
        'Delivered ${kind.name} verification email via Gmail SMTP.',
        level: LogLevel.info,
      );
    } on GmailSmtpException catch (e, stackTrace) {
      session.log(
        'Gmail SMTP error for ${kind.name}: ${e.message}',
        level: LogLevel.error,
        exception: e,
        stackTrace: stackTrace,
      );
      rethrow;
    } catch (e, stackTrace) {
      session.log(
        'Unexpected SMTP failure for ${kind.name}: $e',
        level: LogLevel.error,
        exception: e,
        stackTrace: stackTrace,
      );
      throw GmailSmtpException('Failed to deliver verification email: $e');
    }
  }

  ({String username, String appPassword}) _resolveCredentials(Session session) {
    final fromPasswordsUser =
        (session.passwords['gmailSmtpUsername'] ??
                session.serverpod.getPassword('gmailSmtpUsername'))
            ?.trim();
    final fromPasswordsPass =
        (session.passwords['gmailSmtpAppPassword'] ??
                session.serverpod.getPassword('gmailSmtpAppPassword'))
            ?.trim();
    final fromEnvUser =
        (Platform.environment['ANVESHAN_SMTP_USERNAME'] ??
                Platform.environment['SERVERPOD_PASSWORD_gmailSmtpUsername'])
            ?.trim();
    final fromEnvPass =
        (Platform.environment['ANVESHAN_SMTP_APP_PASSWORD'] ??
                Platform.environment['SERVERPOD_PASSWORD_gmailSmtpAppPassword'])
            ?.trim();

    final hasPasswordUser =
        fromPasswordsUser != null && fromPasswordsUser.isNotEmpty;
    final hasPasswordPass =
        fromPasswordsPass != null && fromPasswordsPass.isNotEmpty;
    final hasEnvUser = fromEnvUser != null && fromEnvUser.isNotEmpty;
    final hasEnvPass = fromEnvPass != null && fromEnvPass.isNotEmpty;

    session.log(
      'SMTP credential lookup (runMode=${session.serverpod.runMode}): '
      'passwords.gmailSmtpUsername=$hasPasswordUser, '
      'passwords.gmailSmtpAppPassword=$hasPasswordPass, '
      'envUsername=$hasEnvUser, envAppPassword=$hasEnvPass.',
      level: LogLevel.debug,
    );

    final username = hasPasswordUser ? fromPasswordsUser : fromEnvUser;
    final appPassword = hasPasswordPass ? fromPasswordsPass : fromEnvPass;

    if (username == null ||
        username.isEmpty ||
        appPassword == null ||
        appPassword.isEmpty) {
      throw const GmailSmtpException(
        'Missing Gmail SMTP credentials. Configure gmailSmtpUsername and '
        'gmailSmtpAppPassword in config/passwords.yaml (or '
        'SERVERPOD_PASSWORD_gmailSmtpUsername / '
        'SERVERPOD_PASSWORD_gmailSmtpAppPassword).',
      );
    }
    return (username: username, appPassword: appPassword);
  }

  String _subjectFor(VerificationEmailKind kind) => switch (kind) {
        VerificationEmailKind.registration =>
          'KAALQUEST — Verify your email address',
        VerificationEmailKind.passwordReset =>
          'KAALQUEST — Password reset verification code',
        VerificationEmailKind.otpLogin =>
          'KAALQUEST — Your one-time sign-in code',
      };

  static String buildPlainTextBody({
    required VerificationEmailKind kind,
    required String verificationCode,
    required int expiresInMinutes,
  }) {
    final headline = switch (kind) {
      VerificationEmailKind.registration =>
        'Welcome to KAALQUEST! Use the code below to verify your email and complete registration:',
      VerificationEmailKind.passwordReset =>
        'We received a request to reset your KAALQUEST password. Use the code below to proceed:',
      VerificationEmailKind.otpLogin =>
        'Use the one-time verification code below to sign in to KAALQUEST:',
    };

    return '''
KAALQUEST — Historical Exploration & Expeditions

$headline

Verification Code: $verificationCode

This code expires in $expiresInMinutes minutes.
If you did not request this email, you can safely ignore it.
''';
  }

  static String buildHtmlBody({
    required VerificationEmailKind kind,
    required String verificationCode,
    required int expiresInMinutes,
  }) {
    final title = switch (kind) {
      VerificationEmailKind.registration => 'Verify Your Email',
      VerificationEmailKind.passwordReset => 'Reset Your Password',
      VerificationEmailKind.otpLogin => 'One-Time Sign-In Code',
    };
    final intro = switch (kind) {
      VerificationEmailKind.registration =>
        'Welcome to <strong>KAALQUEST</strong>. Enter this verification code in the app to activate your explorer account:',
      VerificationEmailKind.passwordReset =>
        'A password reset was requested for your <strong>KAALQUEST</strong> account. Enter this code to set a new password:',
      VerificationEmailKind.otpLogin =>
        'Use this one-time code to sign in to your <strong>KAALQUEST</strong> account:',
    };
    final escapedCode = const HtmlEscape().convert(verificationCode);

    return '''<!DOCTYPE html>
<html>
<body style="margin:0;padding:24px;background-color:#0D0E11;color:#F3EFE6;font-family:Arial,Helvetica,sans-serif;">
  <div style="max-width:520px;margin:0 auto;background-color:#16181D;border:1px solid #2B2F38;border-radius:12px;padding:28px;">
    <div style="color:#087EFF;font-size:12px;letter-spacing:2px;font-weight:bold;text-transform:uppercase;">KAALQUEST</div>
    <h2 style="margin:8px 0 14px;color:#E6C86E;font-size:22px;">$title</h2>
    <p style="margin:0 0 20px;line-height:1.5;color:#F3EFE6;">$intro</p>
    <div style="background-color:#1F2229;border:1px solid #9A7B1F;border-radius:10px;padding:16px;text-align:center;margin-bottom:20px;">
      <span style="font-size:28px;font-weight:bold;letter-spacing:6px;color:#E6C86E;">$escapedCode</span>
    </div>
    <p style="margin:0 0 8px;font-size:13px;color:#9BA1AE;">This code expires in <strong>$expiresInMinutes minutes</strong>.</p>
    <p style="margin:0;font-size:12px;color:#9BA1AE;">If you did not request this, you can safely ignore this message.</p>
  </div>
</body>
</html>''';
  }

  Future<void> _sendOverStartTls({
    required String username,
    required String appPassword,
    required String recipientEmail,
    required String subject,
    required String textBody,
    required String htmlBody,
  }) async {
    final rawSocket = await Socket.connect(
      smtpHost,
      smtpPort,
      timeout: const Duration(seconds: 15),
    );
    var client = _SmtpConnection(rawSocket);
    try {
      await client.expectCode(220);
      await client.sendCommand('EHLO anveshan.local', 250);
      await client.sendCommand('STARTTLS', 220);

      final secureSocket = await SecureSocket.secure(
        rawSocket,
        host: smtpHost,
      );
      client = _SmtpConnection(secureSocket);

      await client.sendCommand('EHLO anveshan.local', 250);
      await client.sendCommand('AUTH LOGIN', 334);
      await client.sendCommand(base64Encode(utf8.encode(username)), 334);
      await client.sendCommand(base64Encode(utf8.encode(appPassword)), 235);

      await client.sendCommand('MAIL FROM:<$username>', 250);
      await client.sendCommand('RCPT TO:<$recipientEmail>', 250);
      await client.sendCommand('DATA', 354);

      final mime = _buildMimeMessage(
        from: username,
        to: recipientEmail,
        subject: subject,
        textBody: textBody,
        htmlBody: htmlBody,
      );
      await client.sendData(mime, 250);
      await client.sendCommand('QUIT', 221);
    } finally {
      await client.close();
    }
  }

  String _buildMimeMessage({
    required String from,
    required String to,
    required String subject,
    required String textBody,
    required String htmlBody,
  }) {
    final boundary = 'kaalquest_${DateTime.now().microsecondsSinceEpoch}';
    final safeSubject = subject.replaceAll(RegExp(r'[\r\n]'), '');
    final raw = [
      'From: KAALQUEST <$from>',
      'To: <$to>',
      'Subject: $safeSubject',
      'MIME-Version: 1.0',
      'Content-Type: multipart/alternative; boundary="$boundary"',
      '',
      '--$boundary',
      'Content-Type: text/plain; charset=utf-8',
      'Content-Transfer-Encoding: 8bit',
      '',
      textBody,
      '',
      '--$boundary',
      'Content-Type: text/html; charset=utf-8',
      'Content-Transfer-Encoding: 8bit',
      '',
      htmlBody,
      '',
      '--$boundary--',
    ].join('\r\n');

    // RFC 5321 dot-stuffing for lines beginning with '.'
    return raw
        .split('\r\n')
        .map((line) => line.startsWith('.') ? '.$line' : line)
        .join('\r\n');
  }
}

class _SmtpConnection {
  final Socket _socket;
  final StreamIterator<String> _lines;

  _SmtpConnection(this._socket)
      : _lines = StreamIterator(
          utf8.decoder
              .bind(_socket)
              .transform(const LineSplitter()),
        );

  Future<void> sendCommand(String command, int expectedCode) async {
    _socket.write('$command\r\n');
    await _socket.flush();
    await expectCode(expectedCode);
  }

  Future<void> sendData(String data, int expectedCode) async {
    _socket.write('$data\r\n.\r\n');
    await _socket.flush();
    await expectCode(expectedCode);
  }

  Future<void> expectCode(int expectedCode) async {
    while (await _lines.moveNext().timeout(const Duration(seconds: 15))) {
      final line = _lines.current;
      if (line.length < 3) continue;
      final code = int.tryParse(line.substring(0, 3));
      final isContinuation = line.length >= 4 && line[3] == '-';
      if (isContinuation) continue;
      if (code == expectedCode) return;
      throw GmailSmtpException(
        'SMTP rejected command: $line',
        statusCode: code,
      );
    }
    throw const GmailSmtpException('SMTP connection closed unexpectedly.');
  }

  Future<void> close() async {
    await _lines.cancel();
    await _socket.close();
  }
}
