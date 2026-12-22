import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'mapillary_service.dart';
import 'wikimedia_commons_service.dart';

/// Idempotent seeder for the Street View / Mapillary mystery location catalogue.
///
/// Uses Mapillary Graph API v4 first (when `mapillaryAccessToken` is configured
/// on the server) and falls back to Wikimedia Commons monument photographs when
/// Mapillary imagery is unavailable. Never fabricates imagery IDs or URLs.
class MysteryLocationSeeder {
  const MysteryLocationSeeder._();

  static const _mapillary = MapillaryService();
  static const _wikimedia = WikimediaCommonsService();

  /// Seeds active [MysteryLocation] entries for all active [HeritageSite]s.
  /// Safe to call repeatedly; returns the number of newly inserted rows.
  static Future<int> seedFromHeritageSites(
    Session session, {
    bool fetchRemoteImagery = false,
  }) async {
    final sites = await HeritageSite.db.find(
      session,
      where: (t) => t.isActive.equals(true),
    );

    var inserted = 0;
    final now = DateTime.now().toUtc();

    for (final site in sites) {
      final siteId = site.id;
      if (siteId == null) continue;

      var location = await MysteryLocation.db.findFirstRow(
        session,
        where: (t) => t.heritageSiteId.equals(siteId),
      );
      if (location == null) {
        location = await MysteryLocation.db.insertRow(
          session,
          MysteryLocation(
            heritageSiteId: siteId,
            title: site.name,
            latitude: site.latitude,
            longitude: site.longitude,
            panoramaId: null,
            imagerySource: null,
            mapillaryImageId: null,
            imageUrl: null,
            attribution: null,
            isPanoramic: false,
            imageryDate: null,
            isStreetViewVerified: false,
            isActive: true,
            createdAt: now,
            updatedAt: now,
          ),
        );
        inserted++;
      }

      if (fetchRemoteImagery && location.imageUrl == null) {
        await refreshLocationImagery(session, location);
      }
    }

    if (inserted > 0) {
      session.log(
        'Seeded $inserted Street View mystery location(s).',
        level: LogLevel.info,
      );
    }
    return inserted;
  }

  /// Queries Mapillary Graph API v4 first, then Wikimedia Commons fallback,
  /// and updates [location] with verified metadata.
  static Future<MysteryLocation> refreshLocationImagery(
    Session session,
    MysteryLocation location, {
    String? cityHint,
  }) async {
    final now = DateTime.now().toUtc();
    final mapillaryHit = await _mapillary.findNearestImagery(
      session,
      latitude: location.latitude,
      longitude: location.longitude,
    );
    if (mapillaryHit != null) {
      location
        ..imagerySource = 'mapillary'
        ..mapillaryImageId = mapillaryHit.imageId
        ..panoramaId = mapillaryHit.isPanoramic ? mapillaryHit.imageId : null
        ..imageUrl = mapillaryHit.imageUrl
        ..attribution = mapillaryHit.attribution
        ..isPanoramic = mapillaryHit.isPanoramic
        ..imageryDate = mapillaryHit.imageryDate
        ..isStreetViewVerified = true
        ..isActive = true
        ..updatedAt = now;
      return await MysteryLocation.db.updateRow(session, location);
    }

    final wikiHit = await _wikimedia.findMonumentPhoto(
      session,
      siteName: location.title,
      city: cityHint,
    );
    if (wikiHit != null) {
      location
        ..imagerySource = 'wikimedia'
        ..mapillaryImageId = null
        ..panoramaId = null
        ..imageUrl = wikiHit.imageUrl
        ..attribution = wikiHit.attribution
        ..isPanoramic = false
        ..imageryDate = wikiHit.imageryDate
        ..isStreetViewVerified = true
        ..isActive = true
        ..updatedAt = now;
      return await MysteryLocation.db.updateRow(session, location);
    }

    return location;
  }
}
