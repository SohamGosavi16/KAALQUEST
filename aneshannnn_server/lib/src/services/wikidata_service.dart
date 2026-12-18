import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

/// Structured historical metadata extracted from Wikidata SPARQL.
class WikidataMetadataResult {
  final String? constructionPeriod;
  final String? historicalEra;
  final String? architectOrBuilder;
  final String? unescoDesignation;

  const WikidataMetadataResult({
    this.constructionPeriod,
    this.historicalEra,
    this.architectOrBuilder,
    this.unescoDesignation,
  });
}

/// Official Wikidata Query Service (SPARQL) client.
class WikidataService {
  const WikidataService();

  static const _userAgent =
      'KaalQuestHeritageApp/1.0 (https://kaalquest.local; heritage-education)';

  /// Queries structured metadata for a validated Wikidata entity ID (e.g. `Q189756`).
  Future<WikidataMetadataResult?> fetchEntityMetadata(
    Session session,
    String wikidataId,
  ) async {
    final cleanId = wikidataId.trim().toUpperCase();
    if (!RegExp(r'^Q\d+$').hasMatch(cleanId)) return null;

    final sparql =
        '''
SELECT ?inception ?architectLabel ?patronLabel ?heritageLabel ?eraLabel WHERE {
  OPTIONAL { wd:$cleanId wdt:P571 ?inception. }
  OPTIONAL { wd:$cleanId wdt:P84 ?architect. }
  OPTIONAL { wd:$cleanId wdt:P88 ?patron. }
  OPTIONAL { wd:$cleanId wdt:P1435 ?heritage. }
  OPTIONAL { wd:$cleanId wdt:P2348 ?era. }
  SERVICE wikibase:label { bd:serviceParam wikibase:language "en". }
}
LIMIT 5
''';

    final uri = Uri.https('query.wikidata.org', '/sparql', {
      'query': sparql,
      'format': 'json',
    });

    final http = HttpClient()..connectionTimeout = const Duration(seconds: 10);
    try {
      final req = await http.getUrl(uri);
      req.headers.set(HttpHeaders.userAgentHeader, _userAgent);
      req.headers.set(
        HttpHeaders.acceptHeader,
        'application/sparql-results+json',
      );
      final res = await req.close();
      if (res.statusCode != 200) return null;

      final body = await res.transform(utf8.decoder).join();
      return parseSparqlResult(body);
    } catch (e) {
      session.log('Wikidata SPARQL lookup failed: $e', level: LogLevel.warning);
      return null;
    } finally {
      http.close(force: true);
    }
  }

  /// Parses Wikidata SPARQL JSON cleanly, handling missing optional properties.
  static WikidataMetadataResult? parseSparqlResult(String jsonBody) {
    final decoded = jsonDecode(jsonBody);
    if (decoded is! Map<String, dynamic>) return null;
    final results = decoded['results'] as Map<String, dynamic>?;
    final bindings = results?['bindings'] as List?;
    if (bindings == null || bindings.isEmpty) return null;

    String? firstVal(String key) {
      for (final row in bindings) {
        if (row is! Map<String, dynamic>) continue;
        final cell = row[key] as Map<String, dynamic>?;
        final value = cell?['value']?.toString().trim();
        if (value != null && value.isNotEmpty) return value;
      }
      return null;
    }

    final rawInception = firstVal('inception');
    String? constructionPeriod;
    if (rawInception != null) {
      final yearMatch = RegExp(r'^(-?\d{1,4})').firstMatch(rawInception);
      constructionPeriod = yearMatch != null
          ? yearMatch.group(1)
          : rawInception;
    }

    final architect = firstVal('architectLabel') ?? firstVal('patronLabel');
    final heritage = firstVal('heritageLabel');
    final era = firstVal('eraLabel');

    return WikidataMetadataResult(
      constructionPeriod: constructionPeriod,
      historicalEra: era,
      architectOrBuilder: architect,
      unescoDesignation: heritage,
    );
  }
}
