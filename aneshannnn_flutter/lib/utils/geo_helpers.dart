import 'package:aneshannnn_client/aneshannnn_client.dart';
import 'package:latlong2/latlong.dart';

const _distance = Distance();

/// Returns true when [site] has finite, valid WGS84 coordinates.
bool hasValidCoordinates(HeritageSite site) {
  final lat = site.latitude;
  final lon = site.longitude;
  return lat.isFinite &&
      lon.isFinite &&
      lat >= -90.0 &&
      lat <= 90.0 &&
      lon >= -180.0 &&
      lon <= 180.0;
}

/// Computes great-circle distance in meters using `latlong2`.
double calculateDistanceMeters(
  double lat1,
  double lon1,
  double lat2,
  double lon2,
) {
  return _distance.as(
    LengthUnit.Meter,
    LatLng(lat1, lon1),
    LatLng(lat2, lon2),
  );
}

/// Filters active sites with valid coordinates within [radiusMeters] and
/// sorts them ascending by distance from ([userLat], [userLon]).
List<NearbyHeritageSite> computeNearbySites({
  required List<HeritageSite> sites,
  required double userLat,
  required double userLon,
  required double radiusMeters,
}) {
  final results = <NearbyHeritageSite>[];
  for (final site in sites) {
    if (!site.isActive || !hasValidCoordinates(site)) continue;
    final meters = calculateDistanceMeters(
      userLat,
      userLon,
      site.latitude,
      site.longitude,
    );
    if (meters <= radiusMeters) {
      results.add(NearbyHeritageSite(site: site, distanceMeters: meters));
    }
  }
  results.sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));
  return results;
}

/// Formats distance cleanly in meters or kilometers.
String formatDistance(double meters) {
  if (meters >= 1000.0) {
    return '${(meters / 1000.0).toStringAsFixed(2)} km';
  }
  return '${meters.toStringAsFixed(0)} m';
}
