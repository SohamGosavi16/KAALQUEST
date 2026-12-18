import 'location_types.dart';

/// Web / unsupported-platform fallback implementation.
/// Always reports [LocationAccessStatus.unsupported] and never returns mock GPS data.
Future<LocationAccessStatus> ensureForegroundPermissionImpl() async {
  return LocationAccessStatus.unsupported;
}

Future<LocationFix> getCurrentPositionImpl() {
  return Future.error(
    UnsupportedError(
      'Automatic GPS is not available on this platform (Flutter Web preview).',
    ),
  );
}

Stream<LocationFix> watchPositionImpl({int distanceFilterMeters = 5}) {
  return const Stream.empty();
}

Future<bool> openAppSettingsImpl() async => false;

Future<bool> openLocationSettingsImpl() async => false;
