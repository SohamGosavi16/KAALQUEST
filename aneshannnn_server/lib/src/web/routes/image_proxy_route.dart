import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

/// Secure HTTPS image proxy for Flutter Web (CORS/CanvasKit compatibility).
///
/// Only fetches images from explicitly allowlisted heritage and street-level
/// imagery hosts (`whc.unesco.org`, `upload.wikimedia.org`, `*.fbcdn.net`,
/// `*.mapillary.com`), validates DNS resolution against private/loopback/
/// link-local IP ranges to prevent SSRF, re-validates every redirect target,
/// enforces image-only MIME types and a 10 MB size cap, and never forwards
/// credentials or logs signed URL query strings.
class ImageProxyRoute extends Route {
  ImageProxyRoute() : super(methods: {Method.get, Method.options});

  static const int maxUrlLength = 2048;
  static const int maxImageBytes = 10 * 1024 * 1024; // 10 MB
  static const int maxCacheableBytes = 4 * 1024 * 1024; // 4 MB per entry
  static const int maxCacheEntries = 32;
  static const Duration cacheTtl = Duration(minutes: 10);
  static const int maxRedirects = 3;
  static const Duration connectTimeout = Duration(seconds: 8);
  static const Duration requestTimeout = Duration(seconds: 12);
  static const Duration overallDeadline = Duration(seconds: 20);

  static const Set<String> allowedMimeTypes = {
    'image/jpeg',
    'image/png',
    'image/webp',
    'image/gif',
    'image/avif',
  };

  static final RegExp _unescoDocumentPath = RegExp(r'^/document/\d+/?$');

  static final _cache = <String, _CachedImage>{};

  static const String _upstreamUserAgent =
      'KaalQuestHeritageApp/1.0 (https://kaalquest.serverpod.space; heritage-education)';

  static const Set<String> _exactAllowedHosts = {
    'whc.unesco.org',
    'upload.wikimedia.org',
  };

  static const List<String> _allowedSuffixes = [
    '.fbcdn.net',
    '.mapillary.com',
  ];

  static final RegExp _hostnamePattern = RegExp(
    r'^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+$',
  );

  static const Set<String> _exactAllowedOrigins = {
    'https://kaalquest.serverpod.space',
    'https://kaalquest.api.serverpod.space',
  };

  /// Validates that [rawUrl] is an HTTPS URL on an approved host with no
  /// embedded credentials, non-default port, or IP-literal host.
  static Uri? validateTargetUrl(String? rawUrl) {
    if (rawUrl == null) return null;
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty || trimmed.length > maxUrlLength) return null;

    final uri = Uri.tryParse(trimmed);
    if (uri == null || uri.scheme.toLowerCase() != 'https') return null;
    if (uri.userInfo.isNotEmpty) return null;
    if (uri.hasPort && uri.port != 443) return null;

    final host = uri.host.toLowerCase();
    if (!isAllowedHost(host)) return null;
    if (!isAllowedPathForHost(host, uri.path)) return null;
    return uri;
  }

  /// Validates that [path] matches the expected image path for [host].
  static bool isAllowedPathForHost(String rawHost, String rawPath) {
    final host = rawHost.trim().toLowerCase();
    final path = rawPath.trim();
    if (path.isEmpty || !path.startsWith('/')) return false;
    if (path.contains('..')) return false;

    if (host == 'whc.unesco.org') {
      return _unescoDocumentPath.hasMatch(path) || path.startsWith('/uploads/');
    }
    if (host == 'upload.wikimedia.org') {
      return path.startsWith('/wikipedia/commons/');
    }
    // Mapillary signed CDN (*.fbcdn.net) and *.mapillary.com use sharded paths.
    return path.length > 1;
  }

  /// Returns true only for explicitly approved heritage/Mapillary hosts.
  static bool isAllowedHost(String rawHost) {
    final host = rawHost.trim().toLowerCase();
    if (host.isEmpty || !_hostnamePattern.hasMatch(host)) return false;

    // Reject IPv4 literals even if formatted like a hostname.
    if (InternetAddress.tryParse(host) != null) return false;

    if (_exactAllowedHosts.contains(host)) return true;

    for (final suffix in _allowedSuffixes) {
      if (host.endsWith(suffix) && host.length > suffix.length) {
        return true;
      }
    }
    return false;
  }

  /// Returns true if [address] is loopback, private, link-local, multicast,
  /// or otherwise non-publicly routable.
  static bool isBlockedIpAddress(InternetAddress address) {
    if (address.isLoopback || address.isLinkLocal || address.isMulticast) {
      return true;
    }

    final bytes = address.rawAddress;
    if (address.type == InternetAddressType.IPv4 && bytes.length == 4) {
      final a = bytes[0];
      final b = bytes[1];
      if (a == 0) return true; // 0.0.0.0/8
      if (a == 10) return true; // 10.0.0.0/8
      if (a == 100 && b >= 64 && b <= 127) return true; // 100.64.0.0/10 CGNAT
      if (a == 127) return true; // 127.0.0.0/8 loopback
      if (a == 169 && b == 254) return true; // 169.254.0.0/16 link-local
      if (a == 172 && b >= 16 && b <= 31) return true; // 172.16.0.0/12
      if (a == 192 && b == 168) return true; // 192.168.0.0/16
      if (a >= 224) return true; // multicast/reserved
      return false;
    }

    if (address.type == InternetAddressType.IPv6 && bytes.length == 16) {
      final isUnspecified = bytes.every((x) => x == 0);
      if (isUnspecified) return true;
      // Unique local fc00::/7
      if ((bytes[0] & 0xFE) == 0xFC) return true;
      // Link-local fe80::/10
      if (bytes[0] == 0xFE && (bytes[1] & 0xC0) == 0x80) return true;
      // IPv4-mapped IPv6 ::ffff:a.b.c.d
      final isV4Mapped =
          bytes.sublist(0, 10).every((x) => x == 0) &&
          bytes[10] == 0xFF &&
          bytes[11] == 0xFF;
      if (isV4Mapped) {
        final v4 = InternetAddress.fromRawAddress(
          Uint8List.fromList(bytes.sublist(12, 16)),
        );
        return isBlockedIpAddress(v4);
      }
      return false;
    }

    return true;
  }

  /// Resolves the CORS `Access-Control-Allow-Origin` header value for approved
  /// KAALQUEST web origins and local development origins.
  static String? resolveAllowedOrigin(String? originHeader) {
    if (originHeader == null || originHeader.trim().isEmpty) return null;
    final origin = originHeader.trim();
    if (_exactAllowedOrigins.contains(origin)) return origin;

    final uri = Uri.tryParse(origin);
    if (uri == null || uri.scheme.isEmpty) return null;
    final host = uri.host.toLowerCase();
    if ((uri.scheme == 'http' || uri.scheme == 'https') &&
        (host == 'localhost' || host == '127.0.0.1')) {
      return origin;
    }
    return null;
  }

  Headers _corsHeaders(
    String? allowedOrigin, {
    Map<String, List<String>>? extra,
  }) {
    final map = <String, List<String>>{
      'Access-Control-Allow-Methods': ['GET, OPTIONS'],
      'Access-Control-Allow-Headers': ['Content-Type'],
      'Cross-Origin-Resource-Policy': ['cross-origin'],
      'X-Content-Type-Options': ['nosniff'],
      'Vary': ['Origin'],
      if (allowedOrigin != null) 'Access-Control-Allow-Origin': [allowedOrigin],
      ...?extra,
    };
    return Headers.fromMap(map);
  }

  /// Resolves [host] and distinguishes DNS lookup failure from blocked
  /// private/loopback/link-local IP addresses.
  Future<_DnsCheckResult> _checkSafePublicIps(String host) async {
    try {
      final addresses = await InternetAddress.lookup(
        host,
      ).timeout(connectTimeout);
      if (addresses.isEmpty) return _DnsCheckResult.dnsError;
      for (final addr in addresses) {
        if (isBlockedIpAddress(addr)) return _DnsCheckResult.blockedIp;
      }
      return _DnsCheckResult.allowed;
    } on TimeoutException {
      return _DnsCheckResult.dnsError;
    } on SocketException {
      return _DnsCheckResult.dnsError;
    } catch (_) {
      return _DnsCheckResult.dnsError;
    }
  }

  void _logProxyResult(
    Session session, {
    required String host,
    required int status,
    required String cache,
    required String outcome,
    required int durationMs,
    int bytes = 0,
    LogLevel level = LogLevel.info,
  }) {
    session.log(
      'ImageProxy host=$host status=$status cache=$cache bytes=$bytes durationMs=$durationMs outcome=$outcome',
      level: level,
    );
  }

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final stopwatch = Stopwatch()..start();
    final origin = request.headers['origin']?.first;
    final allowedOrigin = resolveAllowedOrigin(origin);

    if (request.method == Method.options) {
      return Response.noContent(headers: _corsHeaders(allowedOrigin));
    }

    final rawUrl = request.queryParameters.raw['url'];
    var currentUri = validateTargetUrl(rawUrl);
    if (currentUri == null) {
      _logProxyResult(
        session,
        host: 'disallowed',
        status: 400,
        cache: 'NONE',
        outcome: 'invalid_url',
        durationMs: stopwatch.elapsedMilliseconds,
        level: LogLevel.warning,
      );
      return Response.badRequest(
        headers: _corsHeaders(allowedOrigin),
        body: Body.fromString(
          'Invalid or disallowed image URL.',
          mimeType: MimeType.plainText,
        ),
      );
    }

    final cacheKey = currentUri.removeFragment().toString();
    final cached = _cache[cacheKey];
    if (cached != null && DateTime.now().toUtc().isBefore(cached.expiresAt)) {
      _logProxyResult(
        session,
        host: currentUri.host,
        status: 200,
        cache: 'HIT',
        outcome: 'ok',
        bytes: cached.bytes.length,
        durationMs: stopwatch.elapsedMilliseconds,
      );
      return Response.ok(
        headers: _corsHeaders(
          allowedOrigin,
          extra: {
            'Cache-Control': ['public, max-age=3600'],
            'X-Proxy-Cache': ['HIT'],
          },
        ),
        body: Body.fromData(cached.bytes, mimeType: cached.mimeType),
      );
    }
    if (cached != null) {
      _cache.remove(cacheKey);
    }

    final http = HttpClient()
      ..connectionTimeout = connectTimeout
      ..autoUncompress = true;

    try {
      HttpClientResponse? finalResponse;
      for (
        var redirectCount = 0;
        redirectCount <= maxRedirects;
        redirectCount++
      ) {
        final safeHost = currentUri!.host;
        final dnsCheck = await _checkSafePublicIps(safeHost);
        if (dnsCheck == _DnsCheckResult.blockedIp) {
          _logProxyResult(
            session,
            host: safeHost,
            status: 403,
            cache: 'MISS',
            outcome: 'blocked_ip',
            durationMs: stopwatch.elapsedMilliseconds,
            level: LogLevel.warning,
          );
          return Response.forbidden(
            headers: _corsHeaders(allowedOrigin),
            body: Body.fromString(
              'Target host is not permitted.',
              mimeType: MimeType.plainText,
            ),
          );
        }
        if (dnsCheck == _DnsCheckResult.dnsError) {
          _logProxyResult(
            session,
            host: safeHost,
            status: 502,
            cache: 'MISS',
            outcome: 'dns_error',
            durationMs: stopwatch.elapsedMilliseconds,
            level: LogLevel.warning,
          );
          return Response(
            502,
            headers: _corsHeaders(allowedOrigin),
            body: Body.fromString(
              'Unable to resolve image host.',
              mimeType: MimeType.plainText,
            ),
          );
        }

        final upstreamReq = await http
            .getUrl(currentUri)
            .timeout(requestTimeout);
        upstreamReq.followRedirects = false;
        upstreamReq.headers.set(
          HttpHeaders.userAgentHeader,
          _upstreamUserAgent,
        );
        upstreamReq.headers.set(HttpHeaders.acceptHeader, 'image/*,*/*;q=0.8');
        final upstreamRes = await upstreamReq.close().timeout(requestTimeout);

        if (upstreamRes.isRedirect) {
          final location = upstreamRes.headers.value(
            HttpHeaders.locationHeader,
          );
          await upstreamRes.drain<void>().timeout(connectTimeout);
          if (location == null || redirectCount >= maxRedirects) {
            _logProxyResult(
              session,
              host: safeHost,
              status: 502,
              cache: 'MISS',
              outcome: 'too_many_redirects',
              durationMs: stopwatch.elapsedMilliseconds,
              level: LogLevel.warning,
            );
            return Response(
              502,
              headers: _corsHeaders(allowedOrigin),
              body: Body.fromString(
                'Too many or invalid redirects.',
                mimeType: MimeType.plainText,
              ),
            );
          }
          final resolved = currentUri.resolve(location);
          final validated = validateTargetUrl(resolved.toString());
          if (validated == null) {
            _logProxyResult(
              session,
              host: safeHost,
              status: 403,
              cache: 'MISS',
              outcome: 'redirect_blocked',
              durationMs: stopwatch.elapsedMilliseconds,
              level: LogLevel.warning,
            );
            return Response.forbidden(
              headers: _corsHeaders(allowedOrigin),
              body: Body.fromString(
                'Redirect target is not permitted.',
                mimeType: MimeType.plainText,
              ),
            );
          }
          currentUri = validated;
          continue;
        }

        finalResponse = upstreamRes;
        break;
      }

      if (finalResponse == null) {
        _logProxyResult(
          session,
          host: currentUri?.host ?? 'unknown',
          status: 502,
          cache: 'MISS',
          outcome: 'upstream_empty',
          durationMs: stopwatch.elapsedMilliseconds,
          level: LogLevel.warning,
        );
        return Response(
          502,
          headers: _corsHeaders(allowedOrigin),
          body: Body.fromString(
            'Upstream image fetch failed.',
            mimeType: MimeType.plainText,
          ),
        );
      }

      final safeHost = currentUri!.host;
      final statusCode = finalResponse.statusCode;
      if (statusCode != 200) {
        await finalResponse.drain<void>().timeout(connectTimeout);
        final mappedStatus = statusCode == 404 || statusCode == 410
            ? statusCode
            : 502;
        _logProxyResult(
          session,
          host: safeHost,
          status: mappedStatus,
          cache: 'MISS',
          outcome: 'upstream_http_$statusCode',
          durationMs: stopwatch.elapsedMilliseconds,
          level: LogLevel.warning,
        );
        return Response(
          mappedStatus,
          headers: _corsHeaders(allowedOrigin),
          body: Body.fromString(
            'Upstream image unavailable.',
            mimeType: MimeType.plainText,
          ),
        );
      }

      final rawContentType =
          finalResponse.headers.contentType?.mimeType.toLowerCase() ?? '';
      if (!allowedMimeTypes.contains(rawContentType)) {
        await finalResponse.drain<void>().timeout(connectTimeout);
        _logProxyResult(
          session,
          host: safeHost,
          status: 502,
          cache: 'MISS',
          outcome: 'bad_mime_$rawContentType',
          durationMs: stopwatch.elapsedMilliseconds,
          level: LogLevel.warning,
        );
        return Response(
          502,
          headers: _corsHeaders(allowedOrigin),
          body: Body.fromString(
            'Upstream did not return a supported image.',
            mimeType: MimeType.plainText,
          ),
        );
      }

      if (finalResponse.contentLength > maxImageBytes) {
        await finalResponse.drain<void>().timeout(connectTimeout);
        _logProxyResult(
          session,
          host: safeHost,
          status: 413,
          cache: 'MISS',
          outcome: 'too_large',
          bytes: finalResponse.contentLength,
          durationMs: stopwatch.elapsedMilliseconds,
          level: LogLevel.warning,
        );
        return Response(
          413,
          headers: _corsHeaders(allowedOrigin),
          body: Body.fromString(
            'Image exceeds maximum allowed size.',
            mimeType: MimeType.plainText,
          ),
        );
      }

      final builder = BytesBuilder(copy: false);
      await for (final chunk in finalResponse.timeout(requestTimeout)) {
        if (stopwatch.elapsed > overallDeadline) {
          throw TimeoutException('ImageProxy exceeded overall deadline.');
        }
        if (builder.length + chunk.length > maxImageBytes) {
          _logProxyResult(
            session,
            host: safeHost,
            status: 413,
            cache: 'MISS',
            outcome: 'too_large',
            bytes: builder.length + chunk.length,
            durationMs: stopwatch.elapsedMilliseconds,
            level: LogLevel.warning,
          );
          return Response(
            413,
            headers: _corsHeaders(allowedOrigin),
            body: Body.fromString(
              'Image exceeds maximum allowed size.',
              mimeType: MimeType.plainText,
            ),
          );
        }
        builder.add(chunk);
      }
      final bytes = builder.takeBytes();
      final parts = rawContentType.split('/');
      final mimeType = parts.length == 2
          ? MimeType(parts[0], parts[1])
          : MimeType.octetStream;

      if (bytes.length <= maxCacheableBytes) {
        while (_cache.length >= maxCacheEntries) {
          _cache.remove(_cache.keys.first);
        }
        _cache[cacheKey] = _CachedImage(
          bytes: bytes,
          mimeType: mimeType,
          expiresAt: DateTime.now().toUtc().add(cacheTtl),
        );
      }

      _logProxyResult(
        session,
        host: safeHost,
        status: 200,
        cache: 'MISS',
        outcome: 'ok',
        bytes: bytes.length,
        durationMs: stopwatch.elapsedMilliseconds,
      );
      return Response.ok(
        headers: _corsHeaders(
          allowedOrigin,
          extra: {
            'Cache-Control': ['public, max-age=3600'],
            'X-Proxy-Cache': ['MISS'],
          },
        ),
        body: Body.fromData(bytes, mimeType: mimeType),
      );
    } on TimeoutException {
      _logProxyResult(
        session,
        host: currentUri?.host ?? 'unknown',
        status: 504,
        cache: 'MISS',
        outcome: 'timeout',
        durationMs: stopwatch.elapsedMilliseconds,
        level: LogLevel.warning,
      );
      return Response(
        504,
        headers: _corsHeaders(allowedOrigin),
        body: Body.fromString(
          'Image fetch timed out.',
          mimeType: MimeType.plainText,
        ),
      );
    } catch (e) {
      _logProxyResult(
        session,
        host: currentUri?.host ?? 'unknown',
        status: 502,
        cache: 'MISS',
        outcome: 'error_${e.runtimeType}',
        durationMs: stopwatch.elapsedMilliseconds,
        level: LogLevel.warning,
      );
      return Response(
        502,
        headers: _corsHeaders(allowedOrigin),
        body: Body.fromString(
          'Unable to fetch image right now.',
          mimeType: MimeType.plainText,
        ),
      );
    } finally {
      http.close(force: true);
    }
  }
}

enum _DnsCheckResult { allowed, blockedIp, dnsError }

class _CachedImage {
  final Uint8List bytes;
  final MimeType mimeType;
  final DateTime expiresAt;

  const _CachedImage({
    required this.bytes,
    required this.mimeType,
    required this.expiresAt,
  });
}
