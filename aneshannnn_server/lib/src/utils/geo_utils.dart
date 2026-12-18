import 'dart:math' as math;

/// Bounding box in decimal degrees for fast SQL index pre-filtering.
class GeoBoundingBox {
  const GeoBoundingBox({
    required this.minLat,
    required this.maxLat,
    required this.minLon,
    required this.maxLon,
  });

  final double minLat;
  final double maxLat;
  final double minLon;
  final double maxLon;
}

/// Validates WGS84 latitude and longitude bounds.
void validateCoordinates(double latitude, double longitude) {
  if (!latitude.isFinite || latitude < -90.0 || latitude > 90.0) {
    throw ArgumentError.value(
      latitude,
      'latitude',
      'Must be between -90 and 90.',
    );
  }
  if (!longitude.isFinite || longitude < -180.0 || longitude > 180.0) {
    throw ArgumentError.value(
      longitude,
      'longitude',
      'Must be between -180 and 180.',
    );
  }
}

/// Computes an approximate bounding box around ([lat], [lon]) for [radiusMeters].
GeoBoundingBox computeBoundingBox(double lat, double lon, double radiusMeters) {
  validateCoordinates(lat, lon);
  const metersPerDegreeLat = 111320.0;
  final latDelta = radiusMeters / metersPerDegreeLat;
  final cosLat = math.cos(lat * math.pi / 180.0).abs().clamp(0.01, 1.0);
  final lonDelta = radiusMeters / (metersPerDegreeLat * cosLat);

  return GeoBoundingBox(
    minLat: (lat - latDelta).clamp(-90.0, 90.0),
    maxLat: (lat + latDelta).clamp(-90.0, 90.0),
    minLon: (lon - lonDelta).clamp(-180.0, 180.0),
    maxLon: (lon + lonDelta).clamp(-180.0, 180.0),
  );
}

/// Computes great-circle distance in meters using the Haversine formula.
double haversineDistanceMeters(
  double lat1,
  double lon1,
  double lat2,
  double lon2,
) {
  const earthRadiusMeters = 6371000.0;
  final dLat = _toRadians(lat2 - lat1);
  final dLon = _toRadians(lon2 - lon1);
  final rLat1 = _toRadians(lat1);
  final rLat2 = _toRadians(lat2);

  final a =
      math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(rLat1) *
          math.cos(rLat2) *
          math.sin(dLon / 2) *
          math.sin(dLon / 2);
  final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  return earthRadiusMeters * c;
}

double _toRadians(double degrees) => degrees * math.pi / 180.0;
