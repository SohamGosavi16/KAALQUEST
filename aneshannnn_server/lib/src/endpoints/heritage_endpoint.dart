import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/mapillary_service.dart';
import '../services/wikidata_service.dart';
import '../services/wikimedia_commons_service.dart';
import '../services/wikipedia_service.dart';
import '../utils/geo_utils.dart';

/// Location-based heritage site discovery, Wikipedia/Wikidata enrichment,
/// Wikimedia Commons gallery, Mapillary street imagery, and verified facts.
class HeritageEndpoint extends Endpoint {
  static const _wikipedia = WikipediaService();
  static const _wikidata = WikidataService();
  static const _commons = WikimediaCommonsService();
  static const _mapillary = MapillaryService();
  static const _cacheTtl = Duration(days: 7);

  /// Finds active heritage sites within [radiusMeters] using indexed bbox query.
  Future<List<NearbyHeritageSite>> findNearby(
    Session session, {
    required double latitude,
    required double longitude,
    double radiusMeters = 5000.0,
    int limit = 20,
  }) async {
    validateCoordinates(latitude, longitude);
    if (radiusMeters <= 0 || radiusMeters > 200000.0) {
      throw ArgumentError('radiusMeters must be between 1 and 200000.');
    }
    final clampedLimit = limit.clamp(1, 100);
    final bbox = computeBoundingBox(latitude, longitude, radiusMeters);

    final candidates = await HeritageSite.db.find(
      session,
      where: (t) =>
          t.isActive.equals(true) &
          t.latitude.between(bbox.minLat, bbox.maxLat) &
          t.longitude.between(bbox.minLon, bbox.maxLon),
      limit: clampedLimit * 3,
    );

    final nearby = <NearbyHeritageSite>[];
    for (final site in candidates) {
      final distance = haversineDistanceMeters(
        latitude,
        longitude,
        site.latitude,
        site.longitude,
      );
      if (distance <= radiusMeters) {
        nearby.add(NearbyHeritageSite(site: site, distanceMeters: distance));
      }
    }

    nearby.sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));
    return nearby.take(clampedLimit).toList();
  }

  /// Lists active heritage sites ordered by name for site selectors.
  Future<List<HeritageSite>> listActiveSites(
    Session session, {
    int limit = 200,
  }) async {
    final clampedLimit = limit.clamp(1, 500);
    return HeritageSite.db.find(
      session,
      where: (t) => t.isActive.equals(true),
      orderBy: (t) => t.name,
      limit: clampedLimit,
    );
  }

  /// Queries global heritage sites by bounding box, search query, category,
  /// country, or district, returning spatial clusters at low zoom levels.
  Future<GlobalHeritageResult> queryGlobalSites(
    Session session, {
    double? minLat,
    double? maxLat,
    double? minLon,
    double? maxLon,
    double zoom = 1.5,
    String? query,
    String? unescoCategory,
    String? appCategory,
    String? country,
    String? district,
    bool includeComponents = false,
    int limit = 80,
    int offset = 0,
  }) async {
    final clampedLimit = limit.clamp(1, 200);
    final clampedOffset = offset < 0 ? 0 : offset;
    final trimmedQuery = query?.trim().toLowerCase() ?? '';
    final trimmedCountry = country?.trim().toLowerCase() ?? '';
    final trimmedDistrict = district?.trim().toLowerCase() ?? '';
    final trimmedUnescoCat = unescoCategory?.trim().toLowerCase() ?? '';
    final trimmedAppCat = appCategory?.trim().toLowerCase() ?? '';

    final useComponents =
        includeComponents || zoom >= 9.0 || trimmedQuery.isNotEmpty;

    final rows = await HeritageSite.db.find(
      session,
      where: (t) {
        var expr = t.isActive.equals(true);
        if (!useComponents) {
          expr = expr & t.isComponent.equals(false);
        }
        if (minLat != null && maxLat != null) {
          expr = expr & t.latitude.between(minLat, maxLat);
        }
        if (minLon != null && maxLon != null && minLon <= maxLon) {
          expr = expr & t.longitude.between(minLon, maxLon);
        }
        if (trimmedUnescoCat.isNotEmpty) {
          expr = expr & t.unescoCategory.ilike(trimmedUnescoCat);
        }
        if (trimmedAppCat.isNotEmpty) {
          expr = expr & t.category.ilike(trimmedAppCat);
        }
        if (trimmedCountry.isNotEmpty) {
          expr = expr & t.country.ilike('%$trimmedCountry%');
        }
        if (trimmedDistrict.isNotEmpty) {
          expr = expr & t.district.ilike(trimmedDistrict);
        }
        return expr;
      },
      orderBy: (t) => t.name,
    );

    final filtered = rows.where((s) {
      if (trimmedUnescoCat.isNotEmpty &&
          (s.unescoCategory ?? '').toLowerCase() != trimmedUnescoCat) {
        return false;
      }
      if (trimmedAppCat.isNotEmpty &&
          s.category.toLowerCase() != trimmedAppCat) {
        return false;
      }
      if (trimmedCountry.isNotEmpty &&
          !s.country.toLowerCase().contains(trimmedCountry)) {
        return false;
      }
      if (trimmedDistrict.isNotEmpty &&
          (s.district ?? '').toLowerCase() != trimmedDistrict) {
        return false;
      }
      if (trimmedQuery.isNotEmpty) {
        final hay =
            '${s.name} ${s.country} ${s.city} ${s.region ?? ''} ${s.state} ${s.district ?? ''} ${s.unescoId ?? ''} ${s.unescoCategory ?? ''} ${s.category}'
                .toLowerCase();
        if (!hay.contains(trimmedQuery)) return false;
      }
      return true;
    }).toList();

    if (trimmedQuery.isNotEmpty) {
      filtered.sort((a, b) {
        if (a.isComponent != b.isComponent) {
          return a.isComponent ? 1 : -1;
        }
        return a.name.compareTo(b.name);
      });
    }

    final seenIds = <int>{};
    final deduped = <HeritageSite>[];
    for (final s in filtered) {
      final sid = s.id;
      if (sid != null && !seenIds.add(sid)) continue;
      deduped.add(s);
    }

    final listSlice = deduped.skip(clampedOffset).take(clampedLimit).toList();

    if (zoom >= 5.5 || trimmedQuery.isNotEmpty || deduped.length <= 80) {
      return GlobalHeritageResult(
        sites: listSlice,
        clusters: const [],
        totalCount: deduped.length,
      );
    }

    // Spatial grid clustering at world/continental zoom levels.
    final cellDeg = zoom <= 2.2
        ? 18.0
        : zoom <= 3.8
        ? 9.0
        : 4.0;
    final buckets = <String, List<HeritageSite>>{};
    for (final s in filtered) {
      final latBin = (s.latitude / cellDeg).floor();
      final lonBin = (s.longitude / cellDeg).floor();
      buckets.putIfAbsent('$latBin:$lonBin', () => []).add(s);
    }

    final clusters = <HeritageCluster>[];
    for (final group in buckets.values) {
      var sumLat = 0.0;
      var sumLon = 0.0;
      for (final s in group) {
        sumLat += s.latitude;
        sumLon += s.longitude;
      }
      final count = group.length;
      final rep = group.first;
      clusters.add(
        HeritageCluster(
          latitude: sumLat / count,
          longitude: sumLon / count,
          count: count,
          label: count == 1 ? rep.name : '$count sites',
          singleSiteId: count == 1 ? rep.id : null,
        ),
      );
    }

    return GlobalHeritageResult(
      sites: listSlice,
      clusters: clusters,
      totalCount: filtered.length,
    );
  }

  /// Lists distinct countries represented in active heritage sites using a
  /// lightweight column-only query instead of transferring full site rows.
  Future<List<String>> listCountries(Session session) async {
    final rows = await session.db.unsafeQuery(
      'SELECT DISTINCT "country" FROM "heritage_sites" '
      'WHERE "isActive" = true AND "isComponent" = false',
    );
    final set = <String>{};
    for (final row in rows) {
      final raw = row.first?.toString() ?? '';
      for (final part in raw.split(',')) {
        final trimmed = part.trim();
        if (trimmed.isNotEmpty) set.add(trimmed);
      }
    }
    final list = set.toList()..sort();
    return list;
  }

  /// Returns details for a single active heritage site.
  Future<HeritageSite?> getSiteDetails(Session session, int siteId) async {
    if (siteId <= 0) {
      throw ArgumentError('siteId must be a positive integer.');
    }
    return HeritageSite.db.findFirstRow(
      session,
      where: (t) => t.id.equals(siteId) & t.isActive.equals(true),
    );
  }

  /// Returns verified and published historical facts for a heritage site.
  Future<List<HistoricalFact>> getVerifiedFacts(
    Session session,
    int siteId, {
    int limit = 50,
    int offset = 0,
  }) async {
    if (siteId <= 0) {
      throw ArgumentError('siteId must be a positive integer.');
    }
    final clampedLimit = limit.clamp(1, 100);
    final clampedOffset = offset < 0 ? 0 : offset;

    return HistoricalFact.db.find(
      session,
      where: (t) =>
          t.heritageSiteId.equals(siteId) &
          t.verificationStatus.equals(VerificationStatus.verified) &
          t.isPublished.equals(true),
      orderBy: (t) => t.createdAt.desc(),
      limit: clampedLimit,
      offset: clampedOffset,
    );
  }

  /// Returns verified historical facts from heritage sites near the coordinate.
  Future<List<HistoricalFact>> getHistoricalFeed(
    Session session, {
    required double latitude,
    required double longitude,
    double radiusMeters = 5000.0,
    int limit = 20,
  }) async {
    final nearbySites = await findNearby(
      session,
      latitude: latitude,
      longitude: longitude,
      radiusMeters: radiusMeters,
      limit: 25,
    );
    if (nearbySites.isEmpty) return [];

    final siteIds = nearbySites.map((n) => n.site.id!).toSet();
    final clampedLimit = limit.clamp(1, 100);

    return HistoricalFact.db.find(
      session,
      where: (t) =>
          t.heritageSiteId.inSet(siteIds) &
          t.verificationStatus.equals(VerificationStatus.verified) &
          t.isPublished.equals(true),
      include: HistoricalFact.include(
        heritageSite: HeritageSite.include(),
      ),
      orderBy: (t) => t.verifiedAt.desc(),
      limit: clampedLimit,
    );
  }

  /// Returns a complete detail bundle for [siteId], caching Wikipedia/Wikidata
  /// metadata in PostgreSQL and fetching Commons gallery + Mapillary imagery.
  Future<HeritageDetailBundle> getHeritageDetailBundle(
    Session session,
    int siteId, {
    bool forceRefresh = false,
  }) async {
    final site = await getSiteDetails(session, siteId);
    if (site == null) {
      throw HeritageSiteNotFoundException(
        message: 'Heritage site #$siteId was not found or is inactive.',
        heritageSiteId: siteId,
      );
    }

    final enrichment = await _getOrRefreshEnrichment(
      session,
      site,
      forceRefresh: forceRefresh,
    );
    final facts = await getVerifiedFacts(session, siteId);
    final gallery = await _commons.findMonumentGallery(
      session,
      siteName: site.name,
      city: site.city,
      limit: 8,
    );
    final mapillaryResult = await _mapillary.findImageryAroundSite(
      session,
      latitude: site.latitude,
      longitude: site.longitude,
      radiusMeters: 300.0,
      limit: 10,
    );

    return HeritageDetailBundle(
      site: site,
      enrichment: enrichment,
      verifiedFacts: facts,
      gallery: gallery,
      streetImagery: mapillaryResult.items,
      streetImageryAvailable: mapillaryResult.items.isNotEmpty,
      streetImageryNotice: mapillaryResult.notice,
    );
  }

  /// Fetches Wikimedia Commons monument gallery images for [siteId].
  Future<List<HeritageImage>> getHeritageGallery(
    Session session,
    int siteId, {
    int limit = 8,
  }) async {
    final site = await getSiteDetails(session, siteId);
    if (site == null) {
      throw HeritageSiteNotFoundException(
        message: 'Heritage site #$siteId was not found or is inactive.',
        heritageSiteId: siteId,
      );
    }
    return _commons.findMonumentGallery(
      session,
      siteName: site.name,
      city: site.city,
      limit: limit,
    );
  }

  /// Fetches Mapillary street-level imagery around [siteId].
  Future<List<StreetImageryItem>> getStreetImagery(
    Session session,
    int siteId, {
    double radiusMeters = 300.0,
    int limit = 10,
  }) async {
    final site = await getSiteDetails(session, siteId);
    if (site == null) {
      throw HeritageSiteNotFoundException(
        message: 'Heritage site #$siteId was not found or is inactive.',
        heritageSiteId: siteId,
      );
    }
    final res = await _mapillary.findImageryAroundSite(
      session,
      latitude: site.latitude,
      longitude: site.longitude,
      radiusMeters: radiusMeters.clamp(50.0, 2000.0),
      limit: limit,
    );
    return res.items;
  }

  /// Forces a refresh of cached Wikipedia/Wikidata metadata for [siteId].
  Future<HeritageEnrichment?> refreshHeritageMetadata(
    Session session,
    int siteId,
  ) async {
    final site = await getSiteDetails(session, siteId);
    if (site == null) {
      throw HeritageSiteNotFoundException(
        message: 'Heritage site #$siteId was not found or is inactive.',
        heritageSiteId: siteId,
      );
    }
    return _getOrRefreshEnrichment(session, site, forceRefresh: true);
  }

  Future<HeritageEnrichment?> _getOrRefreshEnrichment(
    Session session,
    HeritageSite site, {
    required bool forceRefresh,
  }) async {
    final now = DateTime.now().toUtc();
    final existing = await HeritageEnrichment.db.findFirstRow(
      session,
      where: (t) => t.heritageSiteId.equals(site.id!),
    );
    if (!forceRefresh &&
        existing != null &&
        now.difference(existing.fetchedAt) < _cacheTtl) {
      return existing;
    }

    final wiki = await _wikipedia.fetchSiteSummary(
      session,
      siteName: site.name,
      city: site.city,
    );
    if (wiki == null) return existing;

    final wikidata = wiki.wikidataId != null
        ? await _wikidata.fetchEntityMetadata(session, wiki.wikidataId!)
        : null;

    if (existing != null) {
      existing
        ..wikipediaTitle = wiki.title
        ..wikipediaUrl = wiki.articleUrl
        ..summary = wiki.summary
        ..wikidataId = wiki.wikidataId
        ..constructionPeriod = wikidata?.constructionPeriod
        ..historicalEra = wikidata?.historicalEra
        ..architectOrBuilder = wikidata?.architectOrBuilder
        ..unescoDesignation = wikidata?.unescoDesignation
        ..fetchedAt = now;
      return HeritageEnrichment.db.updateRow(session, existing);
    }

    return HeritageEnrichment.db.insertRow(
      session,
      HeritageEnrichment(
        heritageSiteId: site.id!,
        wikipediaTitle: wiki.title,
        wikipediaUrl: wiki.articleUrl,
        summary: wiki.summary,
        wikidataId: wiki.wikidataId,
        constructionPeriod: wikidata?.constructionPeriod,
        historicalEra: wikidata?.historicalEra,
        architectOrBuilder: wikidata?.architectOrBuilder,
        unescoDesignation: wikidata?.unescoDesignation,
        fetchedAt: now,
      ),
    );
  }
}
