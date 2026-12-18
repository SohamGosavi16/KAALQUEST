import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Verified Wikimedia Commons photograph fallback metadata.
class WikimediaImageResult {
  final String imageUrl;
  final String attribution;
  final String? imageryDate;

  const WikimediaImageResult({
    required this.imageUrl,
    required this.attribution,
    this.imageryDate,
  });
}

/// Queries the official Wikimedia Commons MediaWiki API for monument
/// photographs, photographer credits, and per-image licenses.
class WikimediaCommonsService {
  const WikimediaCommonsService();

  static const _userAgent =
      'KaalQuestHeritageApp/1.0 (https://kaalquest.local; heritage-education)';

  Future<WikimediaImageResult?> findMonumentPhoto(
    Session session, {
    required String siteName,
  }) async {
    final gallery = await findMonumentGallery(
      session,
      siteName: siteName,
      city: 'India',
      limit: 1,
    );
    if (gallery.isEmpty) return null;
    final first = gallery.first;
    return WikimediaImageResult(
      imageUrl: first.thumbnailUrl,
      attribution: first.attributionText,
    );
  }

  /// Searches Wikimedia Commons for up to [limit] relevant monument photos.
  Future<List<HeritageImage>> findMonumentGallery(
    Session session, {
    required String siteName,
    required String city,
    int limit = 8,
  }) async {
    final clamped = limit.clamp(1, 15);
    final uri = Uri.https('commons.wikimedia.org', '/w/api.php', {
      'action': 'query',
      'generator': 'search',
      'gsrsearch': '$siteName $city monument',
      'gsrnamespace': '6',
      'gsrlimit': '${clamped * 2}',
      'prop': 'imageinfo',
      'iiprop': 'url|extmetadata',
      'iiurlwidth': '1280',
      'format': 'json',
    });

    final http = HttpClient()..connectionTimeout = const Duration(seconds: 10);
    try {
      final req = await http.getUrl(uri);
      req.headers.set(HttpHeaders.userAgentHeader, _userAgent);
      final res = await req.close();
      if (res.statusCode != 200) return const [];

      final body = await res.transform(utf8.decoder).join();
      return parseCommonsGallery(body, limit: clamped);
    } catch (e) {
      session.log(
        'Wikimedia Commons gallery lookup failed: $e',
        level: LogLevel.warning,
      );
      return const [];
    } finally {
      http.close(force: true);
    }
  }

  /// Pure parser for Wikimedia Commons API JSON, usable in unit tests.
  static List<HeritageImage> parseCommonsGallery(
    String jsonBody, {
    int limit = 8,
  }) {
    final decoded = jsonDecode(jsonBody);
    if (decoded is! Map<String, dynamic>) return const [];
    final query = decoded['query'] as Map<String, dynamic>?;
    final pages = query?['pages'] as Map<String, dynamic>?;
    if (pages == null || pages.isEmpty) return const [];

    final results = <HeritageImage>[];
    final seenUrls = <String>{};

    for (final entry in pages.values) {
      if (results.length >= limit) break;
      if (entry is! Map<String, dynamic>) continue;

      final rawTitle = entry['title']?.toString() ?? 'Monument Photo';
      final cleanTitle = rawTitle.replaceFirst(RegExp(r'^File:'), '');
      final lowerTitle = cleanTitle.toLowerCase();
      if (lowerTitle.contains('logo') ||
          lowerTitle.contains('icon') ||
          lowerTitle.contains('map') ||
          lowerTitle.contains('flag')) {
        continue;
      }

      final infoList = entry['imageinfo'] as List?;
      if (infoList == null || infoList.isEmpty) continue;
      final info = infoList.first;
      if (info is! Map<String, dynamic>) continue;

      final originalUrl = info['url']?.toString();
      final thumbUrl = (info['thumburl'] ?? originalUrl)?.toString();
      final commonsPageUrl =
          info['descriptionurl']?.toString() ??
          'https://commons.wikimedia.org/wiki/$rawTitle';
      if (thumbUrl == null ||
          originalUrl == null ||
          seenUrls.contains(thumbUrl)) {
        continue;
      }

      final lowerUrl = originalUrl.toLowerCase();
      if (!lowerUrl.endsWith('.jpg') &&
          !lowerUrl.endsWith('.jpeg') &&
          !lowerUrl.endsWith('.png')) {
        continue;
      }

      final ext = info['extmetadata'] as Map<String, dynamic>?;
      final artist = _stripHtml(ext?['Artist']?['value']?.toString());
      final description = _stripHtml(
        ext?['ImageDescription']?['value']?.toString(),
      );
      final licenseName =
          _stripHtml(ext?['LicenseShortName']?['value']?.toString()) ??
          'See Commons file page';
      final licenseUrl = ext?['LicenseUrl']?['value']?.toString().trim();

      final attribution = artist != null && artist.isNotEmpty
          ? 'Photo by $artist • $licenseName'
          : 'Wikimedia Commons • $licenseName';

      seenUrls.add(thumbUrl);
      results.add(
        HeritageImage(
          title: cleanTitle,
          thumbnailUrl: thumbUrl,
          originalUrl: originalUrl,
          description: description,
          photographer: artist,
          licenseName: licenseName,
          licenseUrl: (licenseUrl == null || licenseUrl.isEmpty)
              ? null
              : licenseUrl,
          commonsPageUrl: commonsPageUrl,
          attributionText: attribution,
        ),
      );
    }

    return results;
  }

  static String? _stripHtml(String? input) {
    if (input == null) return null;
    final stripped = input
        .replaceAll(RegExp(r'<[^>]*>'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return stripped.isEmpty ? null : stripped;
  }
}
