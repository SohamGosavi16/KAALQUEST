import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../utils/geo_utils.dart';

/// Verified imagery metadata returned by Mapillary Graph API v4.
class MapillaryImageResult {
  final String imageId;
  final String imageUrl;
  final bool isPanoramic;
  final double latitude;
  final double longitude;
  final String? imageryDate;
  final String attribution;

  const MapillaryImageResult({
    required this.imageId,
    required this.imageUrl,
    required this.isPanoramic,
    required this.latitude,
    required this.longitude,
    this.imageryDate,
    required this.attribution,
  });
}

/// Server-side client for Mapillary Graph API v4.
/// Keeps `MAPILLARY_ACCESS_TOKEN` strictly on the server and never logs it.
class MapillaryService {
  const MapillaryService();

  static const Duration _connectionTimeout = Duration(seconds: 8);
  static const Duration _requestTimeout = Duration(seconds: 10);
  static const int _maxAttempts = 2;

  /// Returns whether a signed Mapillary CDN URL (`oe=<hexUnixSeconds>`) is
  /// expired or within [safetyBuffer] of expiring.
  static bool isUrlExpired(
    String? url, {
    Duration safetyBuffer = const Duration(minutes: 30),
    DateTime? now,
  }) {
    if (url == null || url.trim().isEmpty) return true;
    final parsed = Uri.tryParse(url.trim());
    if (parsed == null || parsed.host.isEmpty || !parsed.hasScheme) return true;
    final oeHex = parsed.queryParameters['oe'];
    if (oeHex == null || oeHex.isEmpty) return false;
    final expirySeconds = int.tryParse(oeHex, radix: 16);
    if (expirySeconds == null) return false;
    final expiryUtc = DateTime.fromMillisecondsSinceEpoch(
      expirySeconds * 1000,
      isUtc: true,
    );
    final reference = (now ?? DateTime.now()).toUtc().add(safetyBuffer);
    return !expiryUtc.isAfter(reference);
  }

  /// Extracts a safe host label without any query string or secret parameters.
  static String safeUrlHost(String? url) {
    if (url == null || url.trim().isEmpty) return 'none';
    final parsed = Uri.tryParse(url.trim());
    return (parsed != null && parsed.host.isNotEmpty) ? parsed.host : 'invalid';
  }

  String? resolveAccessToken(Session session) {
    final fromPasswords =
        (session.passwords['mapillaryAccessToken'] ??
                session.serverpod.getPassword('mapillaryAccessToken'))
            ?.trim();
    if (fromPasswords != null && fromPasswords.isNotEmpty) {
      return fromPasswords;
    }
    final fromEnv =
        (Platform.environment['MAPILLARY_ACCESS_TOKEN'] ??
                Platform.environment['SERVERPOD_PASSWORD_mapillaryAccessToken'])
            ?.trim();
    if (fromEnv != null && fromEnv.isNotEmpty) {
      return fromEnv;
    }
    return null;
  }

  /// Searches Mapillary Graph API v4 around ([latitude], [longitude]).
  /// Returns imagery items and a safe user-facing notice when unavailable.
  Future<({List<StreetImageryItem> items, String? notice})>
  findImageryAroundSite(
    Session session, {
    required double latitude,
    required double longitude,
    double radiusMeters = 300.0,
    int limit = 10,
  }) async {
    final token = resolveAccessToken(session);
    if (token == null) {
      session.log(
        'Mapillary token missing (neither passwords.mapillaryAccessToken nor MAPILLARY_ACCESS_TOKEN is set).',
        level: LogLevel.warning,
      );
      return (
        items: const <StreetImageryItem>[],
        notice:
            'Mapillary street-level imagery is not configured (MAPILLARY_ACCESS_TOKEN not set on server). Showing Wikimedia Commons gallery instead.',
      );
    }

    final bbox = computeBoundingBox(latitude, longitude, radiusMeters);
    final uri = Uri.https('graph.mapillary.com', '/images', {
      'fields':
          'id,is_pano,thumb_1024_url,thumb_2048_url,captured_at,computed_geometry,creator',
      'bbox': '${bbox.minLon},${bbox.minLat},${bbox.maxLon},${bbox.maxLat}',
      'limit': '${limit.clamp(1, 25)}',
    });

    for (var attempt = 1; attempt <= _maxAttempts; attempt++) {
      final http = HttpClient()..connectionTimeout = _connectionTimeout;
      try {
        final req = await http.getUrl(uri).timeout(_requestTimeout);
        req.headers.set(HttpHeaders.authorizationHeader, 'OAuth $token');
        final res = await req.close().timeout(_requestTimeout);
        final statusCode = res.statusCode;

        if (statusCode == 401 || statusCode == 403) {
          session.log(
            'Mapillary Graph API rejected token (HTTP $statusCode).',
            level: LogLevel.warning,
          );
          return (
            items: const <StreetImageryItem>[],
            notice:
                'Mapillary access token is invalid or expired. Showing Wikimedia Commons gallery instead.',
          );
        }
        if (statusCode == 429) {
          session.log(
            'Mapillary Graph API rate limit reached (HTTP 429).',
            level: LogLevel.warning,
          );
          return (
            items: const <StreetImageryItem>[],
            notice: 'Mapillary rate limit reached. Please try again shortly.',
          );
        }
        if (statusCode >= 500 && attempt < _maxAttempts) {
          session.log(
            'Mapillary Graph API transient HTTP $statusCode (attempt $attempt/$_maxAttempts); retrying.',
            level: LogLevel.warning,
          );
          await Future<void>.delayed(const Duration(milliseconds: 350));
          continue;
        }
        if (statusCode != 200) {
          session.log(
            'Mapillary Graph API returned HTTP $statusCode (radius=${radiusMeters.round()}m).',
            level: LogLevel.warning,
          );
          return (
            items: const <StreetImageryItem>[],
            notice:
                'Mapillary imagery service temporarily unavailable (HTTP $statusCode).',
          );
        }

        final body = await res
            .transform(utf8.decoder)
            .join()
            .timeout(_requestTimeout);
        final items = parseMapillaryImages(
          body,
          fallbackLat: latitude,
          fallbackLon: longitude,
        );
        if (items.isEmpty) {
          session.log(
            'Mapillary Graph API returned 0 usable images (radius=${radiusMeters.round()}m).',
            level: LogLevel.info,
          );
          return (
            items: const <StreetImageryItem>[],
            notice: 'No Mapillary street-level imagery found near this site.',
          );
        }
        final panoCount = items.where((i) => i.isPanoramic).length;
        session.log(
          'Mapillary lookup succeeded: ${items.length} image(s) ($panoCount pano, radius=${radiusMeters.round()}m, host=${safeUrlHost(items.first.imageUrl)}).',
          level: LogLevel.info,
        );
        return (items: items, notice: null);
      } catch (e) {
        final isRetryable =
            e is TimeoutException || e is SocketException || e is HttpException;
        session.log(
          'Mapillary lookup failed (${e.runtimeType}, attempt $attempt/$_maxAttempts, radius=${radiusMeters.round()}m).',
          level: LogLevel.warning,
        );
        if (isRetryable && attempt < _maxAttempts) {
          await Future<void>.delayed(const Duration(milliseconds: 350));
          continue;
        }
        return (
          items: const <StreetImageryItem>[],
          notice:
              'Unable to reach Mapillary right now. Showing Wikimedia Commons gallery instead.',
        );
      } finally {
        http.close(force: true);
      }
    }

    return (
      items: const <StreetImageryItem>[],
      notice:
          'Unable to reach Mapillary right now. Showing Wikimedia Commons gallery instead.',
    );
  }

  /// Convenience helper returning the best single Mapillary image (prefers pano).
  /// Widens the search radius once to [expandedRadiusMeters] if the initial
  /// search returns no imagery.
  Future<MapillaryImageResult?> findNearestImagery(
    Session session, {
    required double latitude,
    required double longitude,
    double radiusMeters = 250.0,
    double expandedRadiusMeters = 750.0,
  }) async {
    var result = await findImageryAroundSite(
      session,
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      limit: 20,
    );
    if (result.items.isEmpty &&
        expandedRadiusMeters > radiusMeters &&
        resolveAccessToken(session) != null) {
      result = await findImageryAroundSite(
        session,
        latitude: latitude,
        longitude: longitude,
        radiusMeters: expandedRadiusMeters,
        limit: 20,
      );
    }
    if (result.items.isEmpty) return null;
    final chosen = result.items.firstWhere(
      (i) => i.isPanoramic,
      orElse: () => result.items.first,
    );
    return MapillaryImageResult(
      imageId: chosen.imageId,
      imageUrl: chosen.imageUrl,
      isPanoramic: chosen.isPanoramic,
      latitude: chosen.latitude,
      longitude: chosen.longitude,
      imageryDate: chosen.capturedAt,
      attribution: chosen.attributionText,
    );
  }

  /// Pure parser for Mapillary Graph API v4 `/images` JSON.
  static List<StreetImageryItem> parseMapillaryImages(
    String jsonBody, {
    required double fallbackLat,
    required double fallbackLon,
  }) {
    try {
      final decoded = jsonDecode(jsonBody);
      if (decoded is! Map<String, dynamic>) return const [];
      final data = decoded['data'] as List?;
      if (data == null || data.isEmpty) return const [];

      final panos = <StreetImageryItem>[];
      final planar = <StreetImageryItem>[];

      for (final raw in data) {
        if (raw is! Map<String, dynamic>) continue;
        final id = raw['id']?.toString();
        final url = (raw['thumb_2048_url'] ?? raw['thumb_1024_url'])
            ?.toString()
            .trim();
        if (id == null || id.isEmpty || url == null || url.isEmpty) continue;
        final parsed = Uri.tryParse(url);
        if (parsed == null || parsed.scheme != 'https' || parsed.host.isEmpty) {
          continue;
        }

        final isPano = raw['is_pano'] == true;
        final geom = raw['computed_geometry'] as Map<String, dynamic>?;
        final coords = geom?['coordinates'] as List?;
        final imgLon = (coords != null && coords.length >= 2)
            ? (coords[0] as num).toDouble()
            : fallbackLon;
        final imgLat = (coords != null && coords.length >= 2)
            ? (coords[1] as num).toDouble()
            : fallbackLat;

        String? capturedAt;
        final rawCaptured = raw['captured_at'];
        if (rawCaptured is num) {
          final dt = DateTime.fromMillisecondsSinceEpoch(
            rawCaptured.toInt(),
            isUtc: true,
          );
          capturedAt =
              '${dt.year.toString().padLeft(4, '0')}-${dt.month.toString().padLeft(2, '0')}';
        }

        final creator = raw['creator'] as Map<String, dynamic>?;
        final username = creator?['username']?.toString();
        final attribution = (username != null && username.isNotEmpty)
            ? '© Mapillary • Imagery by $username'
            : '© Mapillary';

        final item = StreetImageryItem(
          imageId: id,
          imageUrl: url,
          isPanoramic: isPano,
          latitude: imgLat,
          longitude: imgLon,
          capturedAt: capturedAt,
          creatorUsername: username,
          attributionText: attribution,
        );

        if (isPano) {
          panos.add(item);
        } else {
          planar.add(item);
        }
      }

      return [...panos, ...planar];
    } catch (_) {
      return const [];
    }
  }
}
