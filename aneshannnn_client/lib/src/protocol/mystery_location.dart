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
import 'package:aneshannnn_client/src/protocol/protocol.dart' as _i5wq0b4s;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'heritage_site.dart' as _imovpp2i;

/// Catalogue entry for a Street View mystery location linked to a HeritageSite.
abstract class MysteryLocation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MysteryLocation._({
    this.id,
    required this.heritageSiteId,
    this.heritageSite,
    required this.title,
    required this.latitude,
    required this.longitude,
    this.panoramaId,
    this.imagerySource,
    this.mapillaryImageId,
    this.imageUrl,
    this.attribution,
    bool? isPanoramic,
    this.imageryDate,
    bool? isStreetViewVerified,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isPanoramic = isPanoramic ?? false,
       isStreetViewVerified = isStreetViewVerified ?? false,
       isActive = isActive ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory MysteryLocation({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required String title,
    required double latitude,
    required double longitude,
    String? panoramaId,
    String? imagerySource,
    String? mapillaryImageId,
    String? imageUrl,
    String? attribution,
    bool? isPanoramic,
    String? imageryDate,
    bool? isStreetViewVerified,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _MysteryLocationImpl;

  factory MysteryLocation.fromJson(Map<String, dynamic> jsonSerialization) {
    return MysteryLocation(
      id: jsonSerialization['id'] as int?,
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      heritageSite: jsonSerialization['heritageSite'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_imovpp2i.HeritageSite>(
              jsonSerialization['heritageSite'],
            ),
      title: jsonSerialization['title'] as String,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      panoramaId: jsonSerialization['panoramaId'] as String?,
      imagerySource: jsonSerialization['imagerySource'] as String?,
      mapillaryImageId: jsonSerialization['mapillaryImageId'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      attribution: jsonSerialization['attribution'] as String?,
      isPanoramic: jsonSerialization['isPanoramic'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPanoramic']),
      imageryDate: jsonSerialization['imageryDate'] as String?,
      isStreetViewVerified: jsonSerialization['isStreetViewVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isStreetViewVerified'],
            ),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int heritageSiteId;

  _imovpp2i.HeritageSite? heritageSite;

  String title;

  double latitude;

  double longitude;

  String? panoramaId;

  String? imagerySource;

  String? mapillaryImageId;

  String? imageUrl;

  String? attribution;

  bool isPanoramic;

  String? imageryDate;

  bool isStreetViewVerified;

  bool isActive;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [MysteryLocation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MysteryLocation copyWith({
    int? id,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedMysteryLocation$heritageSite(),
    String? title,
    double? latitude,
    double? longitude,
    String? panoramaId,
    String? imagerySource,
    String? mapillaryImageId,
    String? imageUrl,
    String? attribution,
    bool? isPanoramic,
    String? imageryDate,
    bool? isStreetViewVerified,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MysteryLocation',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null) 'heritageSite': heritageSite?.toJson(),
      'title': title,
      'latitude': latitude,
      'longitude': longitude,
      if (panoramaId != null) 'panoramaId': panoramaId,
      if (imagerySource != null) 'imagerySource': imagerySource,
      if (mapillaryImageId != null) 'mapillaryImageId': mapillaryImageId,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (attribution != null) 'attribution': attribution,
      'isPanoramic': isPanoramic,
      if (imageryDate != null) 'imageryDate': imageryDate,
      'isStreetViewVerified': isStreetViewVerified,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MysteryLocation',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null)
        'heritageSite': heritageSite?.toJsonForProtocol(),
      'title': title,
      'latitude': latitude,
      'longitude': longitude,
      if (panoramaId != null) 'panoramaId': panoramaId,
      if (imagerySource != null) 'imagerySource': imagerySource,
      if (mapillaryImageId != null) 'mapillaryImageId': mapillaryImageId,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (attribution != null) 'attribution': attribution,
      'isPanoramic': isPanoramic,
      if (imageryDate != null) 'imageryDate': imageryDate,
      'isStreetViewVerified': isStreetViewVerified,
      'isActive': isActive,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedMysteryLocation$heritageSite extends _isc.UndefinedSentinel
    implements _imovpp2i.HeritageSite {
  const _UndefinedMysteryLocation$heritageSite();
}

class _MysteryLocationImpl extends MysteryLocation {
  _MysteryLocationImpl({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required String title,
    required double latitude,
    required double longitude,
    String? panoramaId,
    String? imagerySource,
    String? mapillaryImageId,
    String? imageUrl,
    String? attribution,
    bool? isPanoramic,
    String? imageryDate,
    bool? isStreetViewVerified,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         heritageSiteId: heritageSiteId,
         heritageSite: heritageSite,
         title: title,
         latitude: latitude,
         longitude: longitude,
         panoramaId: panoramaId,
         imagerySource: imagerySource,
         mapillaryImageId: mapillaryImageId,
         imageUrl: imageUrl,
         attribution: attribution,
         isPanoramic: isPanoramic,
         imageryDate: imageryDate,
         isStreetViewVerified: isStreetViewVerified,
         isActive: isActive,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [MysteryLocation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MysteryLocation copyWith({
    Object? id = _Undefined,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedMysteryLocation$heritageSite(),
    String? title,
    double? latitude,
    double? longitude,
    Object? panoramaId = _Undefined,
    Object? imagerySource = _Undefined,
    Object? mapillaryImageId = _Undefined,
    Object? imageUrl = _Undefined,
    Object? attribution = _Undefined,
    bool? isPanoramic,
    Object? imageryDate = _Undefined,
    bool? isStreetViewVerified,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return MysteryLocation(
      id: id is int? ? id : this.id,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      heritageSite: heritageSite is _isc.UndefinedSentinel
          ? this.heritageSite?.copyWith()
          : heritageSite,
      title: title ?? this.title,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      panoramaId: panoramaId is String? ? panoramaId : this.panoramaId,
      imagerySource: imagerySource is String?
          ? imagerySource
          : this.imagerySource,
      mapillaryImageId: mapillaryImageId is String?
          ? mapillaryImageId
          : this.mapillaryImageId,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      attribution: attribution is String? ? attribution : this.attribution,
      isPanoramic: isPanoramic ?? this.isPanoramic,
      imageryDate: imageryDate is String? ? imageryDate : this.imageryDate,
      isStreetViewVerified: isStreetViewVerified ?? this.isStreetViewVerified,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
