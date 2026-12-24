import 'dart:convert';

import 'package:aneshannnn_server/src/services/mapillary_service.dart';
import 'package:aneshannnn_server/src/services/wikidata_service.dart';
import 'package:aneshannnn_server/src/services/wikimedia_commons_service.dart';
import 'package:aneshannnn_server/src/services/wikipedia_service.dart';
import 'package:test/test.dart';

void main() {
  group('WikipediaService parsing', () {
    test('extracts first search title and summary metadata', () {
      final searchJson = jsonEncode({
        'query': {
          'search': [
            {'title': 'Qutb Minar'},
          ],
        },
      });
      expect(WikipediaService.parseSearchTitle(searchJson), 'Qutb Minar');

      final summaryJson = jsonEncode({
        'title': 'Qutb Minar',
        'extract': 'The Qutb Minar is a minaret and victory tower in Delhi.',
        'wikibase_item': 'Q41982',
        'content_urls': {
          'desktop': {'page': 'https://en.wikipedia.org/wiki/Qutb_Minar'},
        },
      });
      final parsed = WikipediaService.parseSummaryJson(summaryJson);
      expect(parsed, isNotNull);
      expect(parsed!.title, 'Qutb Minar');
      expect(parsed.wikidataId, 'Q41982');
      expect(
        parsed.articleUrl,
        'https://en.wikipedia.org/wiki/Qutb_Minar',
      );
      expect(parsed.summary, contains('minaret and victory tower'));
    });

    test('handles empty or malformed Wikipedia payloads gracefully', () {
      expect(WikipediaService.parseSearchTitle('{}'), isNull);
      expect(WikipediaService.parseSearchTitle('not-json'), isNull);
      expect(WikipediaService.parseSummaryJson('not-json'), isNull);
    });
  });

  group('WikidataService SPARQL parsing', () {
    test('parses complete and partial SPARQL bindings safely', () {
      final fullJson = jsonEncode({
        'results': {
          'bindings': [
            {
              'inception': {'value': '1199-01-01T00:00:00Z'},
              'architectLabel': {'value': 'Qutb ud-Din Aibak'},
              'heritageLabel': {'value': 'UNESCO World Heritage Site'},
              'eraLabel': {'value': 'Delhi Sultanate'},
            },
          ],
        },
      });
      final full = WikidataService.parseSparqlResult(fullJson);
      expect(full, isNotNull);
      expect(full!.constructionPeriod, '1199');
      expect(full.architectOrBuilder, 'Qutb ud-Din Aibak');
      expect(full.unescoDesignation, 'UNESCO World Heritage Site');
      expect(full.historicalEra, 'Delhi Sultanate');

      final missingPropsJson = jsonEncode({
        'results': {
          'bindings': [
            {
              'heritageLabel': {'value': 'Monument of National Importance'},
            },
          ],
        },
      });
      final partial = WikidataService.parseSparqlResult(missingPropsJson);
      expect(partial, isNotNull);
      expect(partial!.constructionPeriod, isNull);
      expect(partial.architectOrBuilder, isNull);
      expect(partial.unescoDesignation, 'Monument of National Importance');
      expect(partial.historicalEra, isNull);

      expect(
        WikidataService.parseSparqlResult(
          jsonEncode({
            'results': {'bindings': []},
          }),
        ),
        isNull,
      );
    });
  });

  group('WikimediaCommonsService parsing', () {
    test(
      'extracts image URLs, strips HTML, and preserves license attribution',
      () {
        final commonsJson = jsonEncode({
          'query': {
            'pages': {
              '123': {
                'title': 'File:Taj_Mahal.jpg',
                'imageinfo': [
                  {
                    'thumburl': 'https://upload.wikimedia.org/taj-thumb.jpg',
                    'url': 'https://upload.wikimedia.org/taj.jpg',
                    'descriptionurl':
                        'https://commons.wikimedia.org/wiki/File:Taj_Mahal.jpg',
                    'extmetadata': {
                      'Artist': {'value': '<a href="#">A. Photographer</a>'},
                      'ImageDescription': {
                        'value': '<b>Taj Mahal</b> at sunrise',
                      },
                      'LicenseShortName': {'value': 'CC BY-SA 4.0'},
                      'LicenseUrl': {
                        'value':
                            'https://creativecommons.org/licenses/by-sa/4.0',
                      },
                    },
                  },
                ],
              },
            },
          },
        });

        final images = WikimediaCommonsService.parseCommonsGallery(commonsJson);
        expect(images, hasLength(1));
        expect(images.first.title, 'Taj_Mahal.jpg');
        expect(images.first.photographer, 'A. Photographer');
        expect(images.first.description, 'Taj Mahal at sunrise');
        expect(images.first.licenseName, 'CC BY-SA 4.0');
        expect(
          images.first.attributionText,
          'Photo by A. Photographer • CC BY-SA 4.0',
        );
      },
    );
  });

  group('MapillaryService parsing', () {
    test('parses panoramic and standard images and handles empty results', () {
      final payload = jsonEncode({
        'data': [
          {
            'id': '123456789',
            'thumb_1024_url': 'https://scontent.xx/mapillary-1.jpg',
            'is_pano': true,
            'captured_at': 1700000000000,
            'creator': {'username': 'street_mapper'},
            'geometry': {
              'coordinates': [77.1855, 28.5245],
            },
          },
          {
            'id': '987654321',
            'thumb_1024_url': 'https://scontent.xx/mapillary-2.jpg',
            'is_pano': false,
            'geometry': {
              'coordinates': [77.1860, 28.5250],
            },
          },
        ],
      });

      final items = MapillaryService.parseMapillaryImages(
        payload,
        fallbackLat: 28.5245,
        fallbackLon: 77.1855,
      );
      expect(items, hasLength(2));
      expect(items.first.imageId, '123456789');
      expect(items.first.isPanoramic, isTrue);
      expect(items.first.creatorUsername, 'street_mapper');
      expect(items.first.attributionText, contains('Mapillary'));
      expect(items[1].isPanoramic, isFalse);

      final empty = MapillaryService.parseMapillaryImages(
        '{"data":[]}',
        fallbackLat: 28.5245,
        fallbackLon: 77.1855,
      );
      expect(empty, isEmpty);
    });

    test('rejects non-HTTPS image URLs during parsing', () {
      final payload = jsonEncode({
        'data': [
          {
            'id': '111',
            'thumb_2048_url': 'http://scontent.xx/insecure.jpg',
            'is_pano': false,
          },
          {
            'id': '222',
            'thumb_2048_url': 'https://scontent.xx/secure.jpg',
            'is_pano': false,
          },
        ],
      });

      final items = MapillaryService.parseMapillaryImages(
        payload,
        fallbackLat: 28.5245,
        fallbackLon: 77.1855,
      );
      expect(items, hasLength(1));
      expect(items.first.imageId, '222');
    });

    test(
      'detects expired signed Mapillary URLs and strips query strings in logs',
      () {
        final now = DateTime.utc(2026, 12, 24, 12, 0);
        final futureHex =
            (now.add(const Duration(hours: 2)).millisecondsSinceEpoch ~/ 1000)
                .toRadixString(16);
        final nearExpiryHex =
            (now.add(const Duration(minutes: 10)).millisecondsSinceEpoch ~/
                    1000)
                .toRadixString(16);
        final pastHex =
            (now.subtract(const Duration(hours: 1)).millisecondsSinceEpoch ~/
                    1000)
                .toRadixString(16);

        expect(
          MapillaryService.isUrlExpired(
            'https://scontent.xx.fbcdn.net/img.jpg?oe=$futureHex&oh=secret',
            now: now,
          ),
          isFalse,
        );
        expect(
          MapillaryService.isUrlExpired(
            'https://scontent.xx.fbcdn.net/img.jpg?oe=$nearExpiryHex&oh=secret',
            now: now,
          ),
          isTrue,
        );
        expect(
          MapillaryService.isUrlExpired(
            'https://scontent.xx.fbcdn.net/img.jpg?oe=$pastHex',
            now: now,
          ),
          isTrue,
        );
        expect(MapillaryService.isUrlExpired(null, now: now), isTrue);
        expect(
          MapillaryService.safeUrlHost(
            'https://scontent.xx.fbcdn.net/m1/v/img.jpg?oh=secret&oe=$futureHex',
          ),
          'scontent.xx.fbcdn.net',
        );
      },
    );

    test('rejects non-HTTPS image URLs during parsing', () {
      final payload = jsonEncode({
        'data': [
          {
            'id': '111',
            'thumb_2048_url': 'http://scontent.xx/insecure.jpg',
            'is_pano': false,
          },
          {
            'id': '222',
            'thumb_2048_url': 'https://scontent.xx/secure.jpg',
            'is_pano': false,
          },
        ],
      });

      final items = MapillaryService.parseMapillaryImages(
        payload,
        fallbackLat: 28.5245,
        fallbackLon: 77.1855,
      );
      expect(items, hasLength(1));
      expect(items.first.imageId, '222');
    });

    test(
      'detects expired signed Mapillary URLs and strips query strings in logs',
      () {
        final now = DateTime.utc(2026, 12, 24, 12, 0);
        final futureHex =
            (now.add(const Duration(hours: 2)).millisecondsSinceEpoch ~/ 1000)
                .toRadixString(16);
        final nearExpiryHex =
            (now.add(const Duration(minutes: 10)).millisecondsSinceEpoch ~/
                    1000)
                .toRadixString(16);
        final pastHex =
            (now.subtract(const Duration(hours: 1)).millisecondsSinceEpoch ~/
                    1000)
                .toRadixString(16);

        expect(
          MapillaryService.isUrlExpired(
            'https://scontent.xx.fbcdn.net/img.jpg?oe=$futureHex&oh=secret',
            now: now,
          ),
          isFalse,
        );
        expect(
          MapillaryService.isUrlExpired(
            'https://scontent.xx.fbcdn.net/img.jpg?oe=$nearExpiryHex&oh=secret',
            now: now,
          ),
          isTrue,
        );
        expect(
          MapillaryService.isUrlExpired(
            'https://scontent.xx.fbcdn.net/img.jpg?oe=$pastHex',
            now: now,
          ),
          isTrue,
        );
        expect(MapillaryService.isUrlExpired(null, now: now), isTrue);
        expect(
          MapillaryService.safeUrlHost(
            'https://scontent.xx.fbcdn.net/m1/v/img.jpg?oh=secret&oe=$futureHex',
          ),
          'scontent.xx.fbcdn.net',
        );
      },
    );
  });
}
