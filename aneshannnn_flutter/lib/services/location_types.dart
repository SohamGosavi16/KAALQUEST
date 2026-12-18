/// Shared platform-independent GPS types for ANVESHAN.
enum LocationAccessStatus {
  granted,
  serviceDisabled,
  denied,
  deniedForever,
  unsupported,
}

/// Immutable GPS coordinate fix. Never contains mocked/hardcoded coordinates.
class LocationFix {
  final double latitude;
  final double longitude;
  final double accuracyMeters;
  final DateTime? timestamp;

  const LocationFix({
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    this.timestamp,
  });
}
