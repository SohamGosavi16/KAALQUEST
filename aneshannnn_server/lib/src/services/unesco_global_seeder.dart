import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../utils/geo_utils.dart';

class UnescoImportReport {
  final int totalRecordsRead;
  final int importedMain;
  final int importedComponents;
  final int linkedExisting;
  final int duplicatesSkipped;
  final int invalidCoordinatesSkipped;

  const UnescoImportReport({
    required this.totalRecordsRead,
    required this.importedMain,
    required this.importedComponents,
    required this.linkedExisting,
    required this.duplicatesSkipped,
    required this.invalidCoordinatesSkipped,
  });

  @override
  String toString() =>
      'UnescoImportReport(read=$totalRecordsRead, main=$importedMain, '
      'components=$importedComponents, linked=$linkedExisting, '
      'duplicatesSkipped=$duplicatesSkipped, invalidCoords=$invalidCoordinatesSkipped)';
}

/// Idempotent importer for the official UNESCO World Heritage dataset
/// (`https://data.unesco.org/explore/assets/whc001/`, CC BY-SA 4.0).
class UnescoGlobalSeeder {
  const UnescoGlobalSeeder._();

  static const String defaultAssetPath = 'assets/data/unesco_whc001.json';
  static const String defaultAttribution =
      'UNESCO World Heritage Centre (data.unesco.org/whc001) • CC BY-SA 4.0';

  static String _normalize(String value) =>
      value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), ' ').trim();

  static String _slugify(String value) {
    final s = value
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    return s.isEmpty ? 'site' : (s.length > 64 ? s.substring(0, 64) : s);
  }

  static bool _isValidCoord(double? lat, double? lon) {
    if (lat == null || lon == null) return false;
    if (!lat.isFinite || !lon.isFinite) return false;
    if (lat < -90.0 || lat > 90.0 || lon < -180.0 || lon > 180.0) return false;
    if (lat == 0.0 && lon == 0.0) return false;
    return true;
  }

  static String _mapAppCategory(String? unescoCategory, String name) {
    final lowerName = name.toLowerCase();
    if (lowerName.contains('cave')) return 'cave';
    if (lowerName.contains('fort') || lowerName.contains('citadel')) {
      return 'fort';
    }
    if (lowerName.contains('temple') ||
        lowerName.contains('cathedral') ||
        lowerName.contains('mosque') ||
        lowerName.contains('church') ||
        lowerName.contains('monastery')) {
      return 'temple';
    }
    if ((unescoCategory ?? '').toLowerCase() == 'natural') return 'natural';
    if ((unescoCategory ?? '').toLowerCase() == 'mixed') return 'mixed';
    return 'monument';
  }

  /// Imports all valid UNESCO World Heritage records and component locations
  /// from [jsonPath], preserving and linking existing Indian heritage sites.
  static Future<UnescoImportReport> seedFromFile(
    Session session, {
    String jsonPath = defaultAssetPath,
  }) async {
    final file = File(jsonPath);
    if (!file.existsSync()) {
      session.log(
        'UNESCO dataset file not found at $jsonPath; skipping global import.',
        level: LogLevel.info,
      );
      return const UnescoImportReport(
        totalRecordsRead: 0,
        importedMain: 0,
        importedComponents: 0,
        linkedExisting: 0,
        duplicatesSkipped: 0,
        invalidCoordinatesSkipped: 0,
      );
    }

    final raw = await file.readAsString();
    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      throw const FormatException('UNESCO JSON root must be a List');
    }

    final existingSites = await HeritageSite.db.find(session);
    final byUnescoId = <String, HeritageSite>{};
    final bySlug = <String, HeritageSite>{};
    final byNormName = <String, HeritageSite>{};

    for (final s in existingSites) {
      if (s.unescoId != null && s.unescoId!.isNotEmpty) {
        byUnescoId[s.unescoId!] = s;
      }
      bySlug[s.slug] = s;
      byNormName[_normalize(s.name)] = s;
    }

    final toInsert = <HeritageSite>[];
    final toUpdate = <HeritageSite>[];
    final now = DateTime.now().toUtc();

    var importedMain = 0;
    var importedComponents = 0;
    var linkedExisting = 0;
    var duplicatesSkipped = 0;
    var invalidCoords = 0;

    for (final item in decoded) {
      if (item is! Map) continue;
      final idNo = item['id_no']?.toString().trim() ?? '';
      final nameEn = item['name_en']?.toString().trim() ?? '';
      if (idNo.isEmpty || nameEn.isEmpty) continue;

      final geoPoint = item['geo_point_2d'];
      double? lat;
      double? lon;
      if (geoPoint is Map) {
        lat = (geoPoint['lat'] as num?)?.toDouble();
        lon = (geoPoint['lon'] as num?)?.toDouble();
      }
      if (!_isValidCoord(lat, lon)) {
        invalidCoords++;
        continue;
      }

      final statesList =
          (item['states_names'] as List?)
              ?.map((e) => e.toString().trim())
              .where((e) => e.isNotEmpty)
              .toList() ??
          const <String>[];
      final countryStr = statesList.isEmpty
          ? 'International'
          : statesList.join(', ');
      final primaryCity = statesList.isNotEmpty ? statesList.first : 'World';
      final region = item['region']?.toString().trim();
      final unescoCategory = item['category']?.toString().trim();
      final yearInt = int.tryParse(item['date_inscribed']?.toString() ?? '');
      final shortDesc = item['short_description_en']?.toString().trim();
      final desc = (shortDesc != null && shortDesc.isNotEmpty)
          ? shortDesc
          : 'UNESCO World Heritage Site ($countryStr).';
      final componentsRaw = item['components_list']?.toString();
      final mainImageUrl = item['main_image_url']?.toString().trim();
      final mainImageAuthor = item['main_image_author']?.toString().trim();
      final unescoUrl = 'https://whc.unesco.org/en/list/$idNo';
      final attr = mainImageAuthor != null && mainImageAuthor.isNotEmpty
          ? '$defaultAttribution • Photo: $mainImageAuthor'
          : defaultAttribution;

      final normName = _normalize(nameEn);
      HeritageSite? existing = byUnescoId[idNo] ?? byNormName[normName];
      if (existing == null && countryStr.contains('India')) {
        for (final candidate in existingSites) {
          if (candidate.district != null && !candidate.isUnesco) {
            continue; // Never merge non-UNESCO regional Maharashtra entries
          }
          final dist = haversineDistanceMeters(
            candidate.latitude,
            candidate.longitude,
            lat!,
            lon!,
          );
          if (dist < 5000.0 &&
              (_normalize(candidate.name).contains(normName.split(' ').first) ||
                  normName.contains(
                    _normalize(candidate.name).split(' ').first,
                  ))) {
            existing = candidate;
            break;
          }
        }
      }

      if (existing != null) {
        if (existing.unescoId == idNo) {
          duplicatesSkipped++;
        } else {
          final updated = existing.copyWith(
            isUnesco: true,
            unescoId: idNo,
            region: region,
            unescoCategory: unescoCategory,
            yearInscribed: yearInt,
            unescoUrl: unescoUrl,
            componentsJson: componentsRaw,
            attribution: attr,
            externalImageUrl: (mainImageUrl != null && mainImageUrl.isNotEmpty)
                ? mainImageUrl
                : existing.externalImageUrl,
            updatedAt: now,
          );
          toUpdate.add(updated);
          byUnescoId[idNo] = updated;
          linkedExisting++;
        }
      } else {
        var slug = 'unesco-$idNo-${_slugify(nameEn)}';
        if (bySlug.containsKey(slug)) {
          slug = 'unesco-$idNo-${toInsert.length}';
        }
        final newSite = HeritageSite(
          name: nameEn,
          slug: slug,
          description: desc,
          city: primaryCity,
          state: region ?? countryStr,
          country: countryStr,
          latitude: lat!,
          longitude: lon!,
          geofenceRadiusMeters: 500.0,
          era: yearInt != null ? 'Inscribed $yearInt' : 'UNESCO World Heritage',
          category: _mapAppCategory(unescoCategory, nameEn),
          protectionCategory: 'UNESCO World Heritage',
          isUnesco: true,
          unescoId: idNo,
          region: region,
          unescoCategory: unescoCategory,
          yearInscribed: yearInt,
          unescoUrl: unescoUrl,
          componentsJson: componentsRaw,
          attribution: attr,
          isComponent: false,
          externalImageUrl: (mainImageUrl != null && mainImageUrl.isNotEmpty)
              ? mainImageUrl
              : null,
          sourceReference: defaultAttribution,
          isActive: true,
          isVerified: true,
          createdAt: now,
          updatedAt: now,
        );
        toInsert.add(newSite);
        byUnescoId[idNo] = newSite;
        bySlug[slug] = newSite;
        byNormName[normName] = newSite;
        importedMain++;
      }

      // Import multi-component coordinates if > 1 component exists.
      if (componentsRaw != null && componentsRaw.isNotEmpty) {
        try {
          final comps = jsonDecode(componentsRaw);
          if (comps is List && comps.length > 1) {
            for (var i = 0; i < comps.length; i++) {
              final c = comps[i];
              if (c is! Map) continue;
              final cLat = (c['latitude'] as num?)?.toDouble();
              final cLon = (c['longitude'] as num?)?.toDouble();
              if (!_isValidCoord(cLat, cLon)) continue;
              final cRef = c['ref']?.toString().trim();
              final compKey = (cRef != null && cRef.isNotEmpty)
                  ? cRef
                  : '$idNo-c${i + 1}';
              if (byUnescoId.containsKey(compKey)) {
                duplicatesSkipped++;
                continue;
              }
              final cName =
                  c['name']?.toString().trim() ?? 'Component ${i + 1}';
              final compSlug = 'unesco-$compKey-${_slugify(cName)}';
              if (bySlug.containsKey(compSlug)) {
                duplicatesSkipped++;
                continue;
              }
              final compSite = HeritageSite(
                name: '$nameEn — $cName',
                slug: compSlug,
                description: desc,
                city: primaryCity,
                state: region ?? countryStr,
                country: countryStr,
                latitude: cLat!,
                longitude: cLon!,
                geofenceRadiusMeters: 300.0,
                era: yearInt != null
                    ? 'Inscribed $yearInt'
                    : 'UNESCO World Heritage',
                category: _mapAppCategory(unescoCategory, cName),
                protectionCategory: 'UNESCO Component Site',
                isUnesco: true,
                unescoId: compKey,
                parentUnescoId: idNo,
                region: region,
                unescoCategory: unescoCategory,
                yearInscribed: yearInt,
                unescoUrl: unescoUrl,
                attribution: attr,
                isComponent: true,
                externalImageUrl:
                    (mainImageUrl != null && mainImageUrl.isNotEmpty)
                    ? mainImageUrl
                    : null,
                sourceReference: defaultAttribution,
                isActive: true,
                isVerified: true,
                createdAt: now,
                updatedAt: now,
              );
              toInsert.add(compSite);
              byUnescoId[compKey] = compSite;
              bySlug[compSlug] = compSite;
              importedComponents++;
            }
          }
        } catch (_) {
          // Ignore malformed component JSON on individual rows.
        }
      }
    }

    await session.db.transaction((transaction) async {
      for (final row in toUpdate) {
        await HeritageSite.db.updateRow(session, row, transaction: transaction);
      }
      const batchSize = 250;
      for (var i = 0; i < toInsert.length; i += batchSize) {
        final end = (i + batchSize < toInsert.length)
            ? i + batchSize
            : toInsert.length;
        await HeritageSite.db.insert(
          session,
          toInsert.sublist(i, end),
          transaction: transaction,
        );
      }
    });

    final report = UnescoImportReport(
      totalRecordsRead: decoded.length,
      importedMain: importedMain,
      importedComponents: importedComponents,
      linkedExisting: linkedExisting,
      duplicatesSkipped: duplicatesSkipped,
      invalidCoordinatesSkipped: invalidCoords,
    );
    session.log(report.toString(), level: LogLevel.info);
    return report;
  }
}
