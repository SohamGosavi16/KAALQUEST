import 'location_service_stub.dart'
    if (dart.library.io) 'location_service_io.dart';
import 'location_types.dart';

export 'location_types.dart';

/// Shared foreground-only location service interface for Web and Android.
/// Never requests background location permissions or returns fake coordinates.
class LocationService {
  const LocationService();

  Future<LocationAccessStatus> ensureForegroundPermission() =>
      ensureForegroundPermissionImpl();

  Future<LocationFix> getCurrentPosition() => getCurrentPositionImpl();

  Stream<LocationFix> watchPosition({int distanceFilterMeters = 5}) =>
      watchPositionImpl(distanceFilterMeters: distanceFilterMeters);

  Future<bool> openAppSettings() => openAppSettingsImpl();

  Future<bool> openLocationSettings() => openLocationSettingsImpl();
}
