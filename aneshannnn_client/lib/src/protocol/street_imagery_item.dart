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

/// Street-level imagery item returned by Mapillary Graph API v4.
abstract class StreetImageryItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StreetImageryItem._({
    required this.imageId,
    required this.imageUrl,
    required this.isPanoramic,
    required this.latitude,
    required this.longitude,
    this.capturedAt,
    this.creatorUsername,
    required this.attributionText,
  });

  factory StreetImageryItem({
    required String imageId,
    required String imageUrl,
    required bool isPanoramic,
    required double latitude,
    required double longitude,
    String? capturedAt,
    String? creatorUsername,
    required String attributionText,
  }) = _StreetImageryItemImpl;

  factory StreetImageryItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreetImageryItem(
      imageId: jsonSerialization['imageId'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String,
      isPanoramic: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isPanoramic'],
      ),
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      capturedAt: jsonSerialization['capturedAt'] as String?,
      creatorUsername: jsonSerialization['creatorUsername'] as String?,
      attributionText: jsonSerialization['attributionText'] as String,
    );
  }

  String imageId;

  String imageUrl;

  bool isPanoramic;

  double latitude;

  double longitude;

  String? capturedAt;

  String? creatorUsername;

  String attributionText;

  /// Returns a shallow copy of this [StreetImageryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StreetImageryItem copyWith({
    String? imageId,
    String? imageUrl,
    bool? isPanoramic,
    double? latitude,
    double? longitude,
    String? capturedAt,
    String? creatorUsername,
    String? attributionText,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreetImageryItem',
      'imageId': imageId,
      'imageUrl': imageUrl,
      'isPanoramic': isPanoramic,
      'latitude': latitude,
      'longitude': longitude,
      if (capturedAt != null) 'capturedAt': capturedAt,
      if (creatorUsername != null) 'creatorUsername': creatorUsername,
      'attributionText': attributionText,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreetImageryItem',
      'imageId': imageId,
      'imageUrl': imageUrl,
      'isPanoramic': isPanoramic,
      'latitude': latitude,
      'longitude': longitude,
      if (capturedAt != null) 'capturedAt': capturedAt,
      if (creatorUsername != null) 'creatorUsername': creatorUsername,
      'attributionText': attributionText,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StreetImageryItemImpl extends StreetImageryItem {
  _StreetImageryItemImpl({
    required String imageId,
    required String imageUrl,
    required bool isPanoramic,
    required double latitude,
    required double longitude,
    String? capturedAt,
    String? creatorUsername,
    required String attributionText,
  }) : super._(
         imageId: imageId,
         imageUrl: imageUrl,
         isPanoramic: isPanoramic,
         latitude: latitude,
         longitude: longitude,
         capturedAt: capturedAt,
         creatorUsername: creatorUsername,
         attributionText: attributionText,
       );

  /// Returns a shallow copy of this [StreetImageryItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StreetImageryItem copyWith({
    String? imageId,
    String? imageUrl,
    bool? isPanoramic,
    double? latitude,
    double? longitude,
    Object? capturedAt = _Undefined,
    Object? creatorUsername = _Undefined,
    String? attributionText,
  }) {
    return StreetImageryItem(
      imageId: imageId ?? this.imageId,
      imageUrl: imageUrl ?? this.imageUrl,
      isPanoramic: isPanoramic ?? this.isPanoramic,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      capturedAt: capturedAt is String? ? capturedAt : this.capturedAt,
      creatorUsername: creatorUsername is String?
          ? creatorUsername
          : this.creatorUsername,
      attributionText: attributionText ?? this.attributionText,
    );
  }
}
