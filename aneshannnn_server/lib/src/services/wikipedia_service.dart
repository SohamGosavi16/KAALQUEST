import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

/// Parsed summary returned from Wikipedia's official MediaWiki/REST APIs.
class WikipediaSummaryResult {
  final String title;
  final String? articleUrl;
  final String? summary;
  final String? wikidataId;

  const WikipediaSummaryResult({
    required this.title,
    this.articleUrl,
    this.summary,
    this.wikidataId,
  });
}

/// Official MediaWiki API + REST Summary API client for heritage sites.
class WikipediaService {
  const WikipediaService();

  static const _userAgent =
      'KaalQuestHeritageApp/1.0 (https://kaalquest.local; heritage-education)';

  /// Searches Wikipedia for [siteName] + [city] and fetches its summary.
  Future<WikipediaSummaryResult?> fetchSiteSummary(
    Session session, {
    required String siteName,
    required String city,
  }) async {
    final http = HttpClient()..connectionTimeout = const Duration(seconds: 10);
    try {
      final searchUri = Uri.https('en.wikipedia.org', '/w/api.php', {
        'action': 'query',
        'list': 'search',
        'srsearch': '$siteName $city India',
        'srlimit': '1',
        'format': 'json',
      });
      final searchReq = await http.getUrl(searchUri);
      searchReq.headers.set(HttpHeaders.userAgentHeader, _userAgent);
      final searchRes = await searchReq.close();
      if (searchRes.statusCode != 200) return null;

      final searchBody = await searchRes.transform(utf8.decoder).join();
      final title = parseSearchTitle(searchBody);
      if (title == null) return null;

      final encodedTitle = Uri.encodeComponent(title.replaceAll(' ', '_'));
      final summaryUri = Uri.https(
        'en.wikipedia.org',
        '/api/rest_v1/page/summary/$encodedTitle',
      );
      final summaryReq = await http.getUrl(summaryUri);
      summaryReq.headers.set(HttpHeaders.userAgentHeader, _userAgent);
      final summaryRes = await summaryReq.close();
      if (summaryRes.statusCode != 200) {
        return WikipediaSummaryResult(title: title);
      }

      final summaryBody = await summaryRes.transform(utf8.decoder).join();
      return parseSummaryJson(summaryBody);
    } catch (e) {
      session.log('Wikipedia lookup failed: $e', level: LogLevel.warning);
      return null;
    } finally {
      http.close(force: true);
    }
  }

  /// Extracts the top Wikipedia page title from MediaWiki search JSON.
  static String? parseSearchTitle(String jsonBody) {
    try {
      final decoded = jsonDecode(jsonBody);
      if (decoded is! Map<String, dynamic>) return null;
      final query = decoded['query'] as Map<String, dynamic>?;
      final results = query?['search'] as List?;
      if (results == null || results.isEmpty) return null;
      final first = results.first;
      if (first is! Map<String, dynamic>) return null;
      final title = first['title']?.toString().trim();
      return (title == null || title.isEmpty) ? null : title;
    } catch (_) {
      return null;
    }
  }

  /// Parses Wikipedia REST v1 summary JSON into [WikipediaSummaryResult].
  static WikipediaSummaryResult? parseSummaryJson(String jsonBody) {
    try {
      final decoded = jsonDecode(jsonBody);
      if (decoded is! Map<String, dynamic>) return null;
      final title = decoded['title']?.toString().trim();
      if (title == null || title.isEmpty) return null;

      final contentUrls = decoded['content_urls'] as Map<String, dynamic>?;
      final desktop = contentUrls?['desktop'] as Map<String, dynamic>?;
      final articleUrl = desktop?['page']?.toString();
      final extract = decoded['extract']?.toString().trim();
      final wikidataId = decoded['wikibase_item']?.toString().trim();

      return WikipediaSummaryResult(
        title: title,
        articleUrl: articleUrl,
        summary: (extract == null || extract.isEmpty) ? null : extract,
        wikidataId: (wikidataId == null || wikidataId.isEmpty)
            ? null
            : wikidataId,
      );
    } catch (_) {
      return null;
    }
  }
}
