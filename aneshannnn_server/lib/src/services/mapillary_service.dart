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

  String? resolveAccessToken(Session session) {
    final fromPasswords =
        (session.passwords['mapillaryAccessToken'] ??
                session.serverpod.getPassword('mapillaryAccessToken'))
            ?.trim();
    final fromEnv =
        (Platform.environment['MAPILLARY_ACCESS_TOKEN'] ??
                Platform.environment['SERVERPOD_PASSWORD_mapillaryAccessToken'])
            ?.trim();
    if (fromPasswords != null && fromPasswords.isNotEmpty) {
      return fromPasswords;
    }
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

    final http = HttpClient()..connectionTimeout = const Duration(seconds: 10);
    try {
      final req = await http.getUrl(uri);
      req.headers.set(HttpHeaders.authorizationHeader, 'OAuth $token');
      final res = await req.close();
      if (res.statusCode == 401 || res.statusCode == 403) {
        session.log(
          'Mapillary Graph API rejected token (HTTP ${res.statusCode}).',
          level: LogLevel.warning,
        );
        return (
          items: const <StreetImageryItem>[],
          notice:
              'Mapillary access token is invalid or expired. Showing Wikimedia Commons gallery instead.',
        );
      }
      if (res.statusCode == 429) {
        session.log(
          'Mapillary Graph API rate limit reached (HTTP 429).',
          level: LogLevel.warning,
        );
        return (
          items: const <StreetImageryItem>[],
          notice: 'Mapillary rate limit reached. Please try again shortly.',
        );
      }
      if (res.statusCode != 200) {
        return (
          items: const <StreetImageryItem>[],
          notice:
              'Mapillary imagery service temporarily unavailable (HTTP ${res.statusCode}).',
        );
      }

      final body = await res.transform(utf8.decoder).join();
      final items = parseMapillaryImages(
        body,
        fallbackLat: latitude,
        fallbackLon: longitude,
      );
      if (items.isEmpty) {
        return (
          items: const <StreetImageryItem>[],
          notice: 'No Mapillary street-level imagery found near this site.',
        );
      }
      return (items: items, notice: null);
    } catch (e) {
      session.log(
        'Mapillary lookup failed (${e.runtimeType}).',
        level: LogLevel.warning,
      );
      return (
        items: const <StreetImageryItem>[],
        notice:
            'Unable to reach Mapillary right now. Showing Wikimedia Commons gallery instead.',
      );
    } finally {
      http.close(force: true);
    }
  }

  /// Convenience helper returning the best single Mapillary image (prefers pano).
  Future<MapillaryImageResult?> findNearestImagery(
    Session session, {
    required double latitude,
    required double longitude,
    double radiusMeters = 250.0,
  }) async {
    final result = await findImageryAroundSite(
      session,
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      limit: 20,
    );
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
            ?.toString();
        if (id == null || id.isEmpty || url == null || url.isEmpty) continue;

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
