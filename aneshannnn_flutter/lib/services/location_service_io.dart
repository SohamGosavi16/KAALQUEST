import 'package:geolocator/geolocator.dart';

import 'location_types.dart';

/// Native (`dart.library.io`) foreground-only GPS implementation via `geolocator`.
Future<LocationAccessStatus> ensureForegroundPermissionImpl() async {
  final serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    return LocationAccessStatus.serviceDisabled;
  }

  var permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
  }

  if (permission == LocationPermission.denied) {
    return LocationAccessStatus.denied;
  }
  if (permission == LocationPermission.deniedForever) {
    return LocationAccessStatus.deniedForever;
  }
  return LocationAccessStatus.granted;
}

Future<LocationFix> getCurrentPositionImpl() async {
  final position = await Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.high,
      timeLimit: Duration(seconds: 15),
    ),
  );
  return _toFix(position);
}

Stream<LocationFix> watchPositionImpl({int distanceFilterMeters = 5}) {
  return Geolocator.getPositionStream(
    locationSettings: LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: distanceFilterMeters,
    ),
  ).map(_toFix);
}

LocationFix _toFix(Position position) {
  return LocationFix(
    latitude: position.latitude,
    longitude: position.longitude,
    accuracyMeters: position.accuracy,
    timestamp: position.timestamp,
  );
}

Future<bool> openAppSettingsImpl() => Geolocator.openAppSettings();

Future<bool> openLocationSettingsImpl() => Geolocator.openLocationSettings();
