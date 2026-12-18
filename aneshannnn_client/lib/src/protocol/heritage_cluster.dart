/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A geographic cluster of heritage sites at low zoom levels.
abstract class HeritageCluster
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HeritageCluster._({
    required this.latitude,
    required this.longitude,
    required this.count,
    required this.label,
    this.singleSiteId,
  });

  factory HeritageCluster({
    required double latitude,
    required double longitude,
    required int count,
    required String label,
    int? singleSiteId,
  }) = _HeritageClusterImpl;

  factory HeritageCluster.fromJson(Map<String, dynamic> jsonSerialization) {
    return HeritageCluster(
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      count: jsonSerialization['count'] as int,
      label: jsonSerialization['label'] as String,
      singleSiteId: jsonSerialization['singleSiteId'] as int?,
    );
  }

  /// Cluster center latitude.
  double latitude;

  /// Cluster center longitude.
  double longitude;

  /// Number of heritage sites in this cluster.
  int count;

  /// Representative site or region label.
  String label;

  /// Representative site ID when count == 1.
  int? singleSiteId;

  /// Returns a shallow copy of this [HeritageCluster]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HeritageCluster copyWith({
    double? latitude,
    double? longitude,
    int? count,
    String? label,
    int? singleSiteId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritageCluster',
      'latitude': latitude,
      'longitude': longitude,
      'count': count,
      'label': label,
      if (singleSiteId != null) 'singleSiteId': singleSiteId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritageCluster',
      'latitude': latitude,
      'longitude': longitude,
      'count': count,
      'label': label,
      if (singleSiteId != null) 'singleSiteId': singleSiteId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HeritageClusterImpl extends HeritageCluster {
  _HeritageClusterImpl({
    required double latitude,
    required double longitude,
    required int count,
    required String label,
    int? singleSiteId,
  }) : super._(
         latitude: latitude,
         longitude: longitude,
         count: count,
         label: label,
         singleSiteId: singleSiteId,
       );

  /// Returns a shallow copy of this [HeritageCluster]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HeritageCluster copyWith({
    double? latitude,
    double? longitude,
    int? count,
    String? label,
    Object? singleSiteId = _Undefined,
  }) {
    return HeritageCluster(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      count: count ?? this.count,
      label: label ?? this.label,
      singleSiteId: singleSiteId is int? ? singleSiteId : this.singleSiteId,
    );
  }
}
