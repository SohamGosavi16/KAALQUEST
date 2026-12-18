import 'dart:convert';

import 'package:flutter/services.dart';

/// Available Explore map styles.
enum AnveshanMapStyle {
  standard,
  satellite,
}

/// Loads and caches the bundled MapLibre dark world style JSON string and
/// constructs the verified Esri World Imagery + OpenFreeMap labels hybrid style.
class MapStyleLoader {
  const MapStyleLoader._();

  static const String assetPath = 'assets/map_styles/anveshan_dark_world.json';
  static const String fallbackUrl = 'https://tiles.openfreemap.org/styles/dark';
  static const String esriSatelliteTileUrl =
      'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}';

  static String? _cachedDarkJson;
  static String? _cachedSatelliteJson;

  static Future<String> loadDarkWorldStyle() =>
      loadStyle(AnveshanMapStyle.standard);

  static Future<String> loadStyle(AnveshanMapStyle style) async {
    if (style == AnveshanMapStyle.satellite) {
      return _cachedSatelliteJson ??= _buildSatelliteStyleJson();
    }
    if (_cachedDarkJson != null) return _cachedDarkJson!;
    try {
      final raw = await rootBundle.loadString(assetPath);
      final trimmed = raw.trim();
      if (trimmed.startsWith('{')) {
        _cachedDarkJson = trimmed;
        return trimmed;
      }
    } catch (_) {}
    return fallbackUrl;
  }

  static String attributionFor(AnveshanMapStyle style) {
    return switch (style) {
      AnveshanMapStyle.standard => '© OpenFreeMap • © OpenStreetMap',
      AnveshanMapStyle.satellite =>
        'Tiles © Esri, Maxar, Earthstar Geographics • Labels © OpenFreeMap',
    };
  }

  static String _buildSatelliteStyleJson() {
    final style = <String, dynamic>{
      'version': 8,
      'sources': {
        'esri_imagery': {
          'type': 'raster',
          'tiles': [esriSatelliteTileUrl],
          'tileSize': 256,
          'maxzoom': 19,
          'attribution':
              'Tiles © Esri — Source: Esri, Maxar, Earthstar Geographics',
        },
        'openmaptiles': {
          'type': 'vector',
          'url': 'https://tiles.openfreemap.org/planet',
        },
      },
      'glyphs': 'https://tiles.openfreemap.org/fonts/{fontstack}/{range}.pbf',
      'layers': [
        {
          'id': 'background',
          'type': 'background',
          'paint': {'background-color': '#07111E'},
        },
        {
          'id': 'esri_satellite',
          'type': 'raster',
          'source': 'esri_imagery',
          'paint': {'raster-opacity': 1.0},
        },
        {
          'id': 'boundary_state',
          'type': 'line',
          'source': 'openmaptiles',
          'source-layer': 'boundary',
          'filter': [
            '==',
            ['get', 'admin_level'],
            4,
          ],
          'paint': {
            'line-color': 'rgba(255,255,255,0.35)',
            'line-dasharray': [2, 2],
            'line-width': 1.0,
          },
        },
        {
          'id': 'boundary_country',
          'type': 'line',
          'source': 'openmaptiles',
          'source-layer': 'boundary',
          'filter': [
            '==',
            ['get', 'admin_level'],
            2,
          ],
          'paint': {
            'line-color': 'rgba(230,238,248,0.65)',
            'line-width': [
              'interpolate',
              ['linear'],
              ['zoom'],
              1,
              0.8,
              6,
              1.6,
            ],
          },
        },
        {
          'id': 'water_name',
          'type': 'symbol',
          'source': 'openmaptiles',
          'source-layer': 'water_name',
          'minzoom': 1.2,
          'layout': {
            'symbol-placement': 'line',
            'symbol-spacing': 500,
            'text-field': [
              'coalesce',
              ['get', 'name_en'],
              ['get', 'name'],
            ],
            'text-font': ['Noto Sans Regular'],
            'text-size': 12,
          },
          'paint': {
            'text-color': '#C9E1FF',
            'text-halo-color': '#050A12',
            'text-halo-width': 1.4,
          },
        },
        {
          'id': 'place_country_major',
          'type': 'symbol',
          'source': 'openmaptiles',
          'source-layer': 'place',
          'minzoom': 1,
          'maxzoom': 9,
          'filter': [
            'all',
            [
              'match',
              ['geometry-type'],
              ['MultiPoint', 'Point'],
              true,
              false,
            ],
            [
              '<=',
              ['get', 'rank'],
              1,
            ],
            [
              '==',
              ['get', 'class'],
              'country',
            ],
            ['has', 'iso_a2'],
          ],
          'layout': {
            'text-field': [
              'coalesce',
              ['get', 'name_en'],
              ['get', 'name'],
            ],
            'text-font': ['Noto Sans Regular'],
            'text-size': [
              'interpolate',
              ['linear'],
              ['zoom'],
              1,
              10,
              4,
              14,
            ],
            'text-transform': 'uppercase',
          },
          'paint': {
            'text-color': '#FFFFFF',
            'text-halo-color': '#050A12',
            'text-halo-width': 1.8,
          },
        },
        {
          'id': 'place_country_minor',
          'type': 'symbol',
          'source': 'openmaptiles',
          'source-layer': 'place',
          'minzoom': 2.8,
          'maxzoom': 9,
          'filter': [
            'all',
            [
              'match',
              ['geometry-type'],
              ['MultiPoint', 'Point'],
              true,
              false,
            ],
            [
              '>=',
              ['get', 'rank'],
              2,
            ],
            [
              '==',
              ['get', 'class'],
              'country',
            ],
            ['has', 'iso_a2'],
          ],
          'layout': {
            'text-field': [
              'coalesce',
              ['get', 'name_en'],
              ['get', 'name'],
            ],
            'text-font': ['Noto Sans Regular'],
            'text-size': [
              'interpolate',
              ['linear'],
              ['zoom'],
              2,
              10,
              6,
              12,
            ],
            'text-transform': 'uppercase',
          },
          'paint': {
            'text-color': '#F2F6FC',
            'text-halo-color': '#050A12',
            'text-halo-width': 1.6,
          },
        },
        {
          'id': 'place_state',
          'type': 'symbol',
          'source': 'openmaptiles',
          'source-layer': 'place',
          'minzoom': 4.5,
          'maxzoom': 12,
          'filter': [
            'all',
            [
              'match',
              ['geometry-type'],
              ['MultiPoint', 'Point'],
              true,
              false,
            ],
            [
              '==',
              ['get', 'class'],
              'state',
            ],
          ],
          'layout': {
            'text-field': [
              'coalesce',
              ['get', 'name_en'],
              ['get', 'name'],
            ],
            'text-font': ['Noto Sans Regular'],
            'text-size': 10.5,
            'text-transform': 'uppercase',
          },
          'paint': {
            'text-color': '#E6EEF8',
            'text-halo-color': '#050A12',
            'text-halo-width': 1.4,
          },
        },
        {
          'id': 'place_city_large',
          'type': 'symbol',
          'source': 'openmaptiles',
          'source-layer': 'place',
          'minzoom': 3.8,
          'maxzoom': 15,
          'filter': [
            'all',
            [
              'match',
              ['geometry-type'],
              ['MultiPoint', 'Point'],
              true,
              false,
            ],
            [
              '<=',
              ['get', 'rank'],
              3,
            ],
            [
              '==',
              ['get', 'class'],
              'city',
            ],
          ],
          'layout': {
            'text-field': [
              'coalesce',
              ['get', 'name_en'],
              ['get', 'name'],
            ],
            'text-font': ['Noto Sans Regular'],
            'text-size': 13,
          },
          'paint': {
            'text-color': '#FFFFFF',
            'text-halo-color': '#050A12',
            'text-halo-width': 1.6,
          },
        },
        {
          'id': 'place_city',
          'type': 'symbol',
          'source': 'openmaptiles',
          'source-layer': 'place',
          'minzoom': 5.5,
          'maxzoom': 15,
          'filter': [
            'all',
            [
              'match',
              ['geometry-type'],
              ['MultiPoint', 'Point'],
              true,
              false,
            ],
            [
              '>',
              ['get', 'rank'],
              3,
            ],
            [
              '==',
              ['get', 'class'],
              'city',
            ],
          ],
          'layout': {
            'text-field': [
              'coalesce',
              ['get', 'name_en'],
              ['get', 'name'],
            ],
            'text-font': ['Noto Sans Regular'],
            'text-size': 11,
          },
          'paint': {
            'text-color': '#E6EEF8',
            'text-halo-color': '#050A12',
            'text-halo-width': 1.5,
          },
        },
        {
          'id': 'place_town',
          'type': 'symbol',
          'source': 'openmaptiles',
          'source-layer': 'place',
          'minzoom': 8.5,
          'maxzoom': 16,
          'filter': [
            'all',
            [
              'match',
              ['geometry-type'],
              ['MultiPoint', 'Point'],
              true,
              false,
            ],
            [
              '==',
              ['get', 'class'],
              'town',
            ],
          ],
          'layout': {
            'text-field': [
              'coalesce',
              ['get', 'name_en'],
              ['get', 'name'],
            ],
            'text-font': ['Noto Sans Regular'],
            'text-size': 10.5,
          },
          'paint': {
            'text-color': '#D7E3F2',
            'text-halo-color': '#050A12',
            'text-halo-width': 1.4,
          },
        },
      ],
    };
    return jsonEncode(style);
  }
}
