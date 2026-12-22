import 'dart:io';

import 'package:aneshannnn_server/src/web/routes/image_proxy_route.dart';
import 'package:test/test.dart';

void main() {
  group('ImageProxyRoute URL & host validation', () {
    test('allows approved heritage and Mapillary HTTPS hosts', () {
      expect(
        ImageProxyRoute.validateTargetUrl(
          'https://whc.unesco.org/document/119616',
        ),
        isNotNull,
      );
      expect(
        ImageProxyRoute.validateTargetUrl(
          'https://upload.wikimedia.org/wikipedia/commons/thumb/a/a9/Example.jpg/800px-Example.jpg',
        ),
        isNotNull,
      );
      expect(
        ImageProxyRoute.validateTargetUrl(
          'https://scontent.fixu4-1.fna.fbcdn.net/m1/v/t6/abc.jpg?oe=6B51E280',
        ),
        isNotNull,
      );
      expect(
        ImageProxyRoute.validateTargetUrl(
          'https://images.mapillary.com/xyz/thumb-1024.jpg',
        ),
        isNotNull,
      );
    });

    test(
      'blocks disallowed hosts, non-HTTPS, credentials, ports, and SSRF',
      () {
        final disallowed = [
          null,
          '',
          'http://whc.unesco.org/document/119616',
          'https://whc.unesco.org:8443/document/119616',
          'https://user:pass@whc.unesco.org/document/119616',
          'https://evil.example/image.jpg',
          'https://evil-fbcdn.net/image.jpg',
          'https://fbcdn.net/image.jpg',
          'https://localhost/secret',
          'https://127.0.0.1/secret',
          'https://169.254.169.254/latest/meta-data/',
          'https://10.0.0.1/admin',
          'https://192.168.1.1/router',
          'https://[::1]/secret',
          'file:///etc/passwd',
        ];
        for (final raw in disallowed) {
          expect(
            ImageProxyRoute.validateTargetUrl(raw),
            isNull,
            reason: 'Expected URL to be blocked: $raw',
          );
        }
      },
    );

    test(
      'rejects private, loopback, link-local, and mapped IPv6 addresses',
      () {
        expect(
          ImageProxyRoute.isBlockedIpAddress(InternetAddress('127.0.0.1')),
          isTrue,
        );
        expect(
          ImageProxyRoute.isBlockedIpAddress(InternetAddress('10.0.0.5')),
          isTrue,
        );
        expect(
          ImageProxyRoute.isBlockedIpAddress(InternetAddress('172.16.0.1')),
          isTrue,
        );
        expect(
          ImageProxyRoute.isBlockedIpAddress(InternetAddress('192.168.1.10')),
          isTrue,
        );
        expect(
          ImageProxyRoute.isBlockedIpAddress(
            InternetAddress('169.254.169.254'),
          ),
          isTrue,
        );
        expect(
          ImageProxyRoute.isBlockedIpAddress(InternetAddress('100.64.0.1')),
          isTrue,
        );
        expect(
          ImageProxyRoute.isBlockedIpAddress(InternetAddress('::1')),
          isTrue,
        );
        expect(
          ImageProxyRoute.isBlockedIpAddress(InternetAddress('fc00::1')),
          isTrue,
        );
        expect(
          ImageProxyRoute.isBlockedIpAddress(InternetAddress('fe80::1')),
          isTrue,
        );
        expect(
          ImageProxyRoute.isBlockedIpAddress(InternetAddress('8.8.8.8')),
          isFalse,
        );
        expect(
          ImageProxyRoute.isBlockedIpAddress(
            InternetAddress('2405:200:1630:b88:face:b00c:0:a7'),
          ),
          isFalse,
        );
      },
    );

    test('allows KAALQUEST and localhost origins only', () {
      expect(
        ImageProxyRoute.resolveAllowedOrigin(
          'https://kaalquest.serverpod.space',
        ),
        'https://kaalquest.serverpod.space',
      );
      expect(
        ImageProxyRoute.resolveAllowedOrigin('http://localhost:5173'),
        'http://localhost:5173',
      );
      expect(
        ImageProxyRoute.resolveAllowedOrigin('http://127.0.0.1:8082'),
        'http://127.0.0.1:8082',
      );
      expect(
        ImageProxyRoute.resolveAllowedOrigin('https://evil.example'),
        isNull,
      );
    });

    test('validates allowed paths per host and rejects traversal', () {
      expect(
        ImageProxyRoute.isAllowedPathForHost(
          'whc.unesco.org',
          '/document/141290',
        ),
        isTrue,
      );
      expect(
        ImageProxyRoute.isAllowedPathForHost(
          'whc.unesco.org',
          '/en/list/252',
        ),
        isFalse,
      );
      expect(
        ImageProxyRoute.isAllowedPathForHost(
          'whc.unesco.org',
          '/document/../en/list/252',
        ),
        isFalse,
      );
      expect(
        ImageProxyRoute.isAllowedPathForHost(
          'upload.wikimedia.org',
          '/wikipedia/commons/thumb/a/a9/Example.jpg/800px-Example.jpg',
        ),
        isTrue,
      );
      expect(
        ImageProxyRoute.isAllowedPathForHost(
          'upload.wikimedia.org',
          '/wikipedia/en/secret.jpg',
        ),
        isFalse,
      );
      expect(
        ImageProxyRoute.allowedMimeTypes.contains('image/svg+xml'),
        isFalse,
      );
      expect(
        ImageProxyRoute.allowedMimeTypes.contains('image/webp'),
        isTrue,
      );
    });
  });
}
