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

/// A discoverable heritage site with geolocation and geofence radius.
abstract class HeritageSite
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HeritageSite._({
    this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.city,
    this.district,
    this.taluka,
    required this.state,
    String? country,
    required this.latitude,
    required this.longitude,
    double? geofenceRadiusMeters,
    this.era,
    required this.category,
    this.protectionCategory,
    bool? isUnesco,
    this.unescoId,
    this.parentUnescoId,
    this.region,
    this.unescoCategory,
    this.yearInscribed,
    this.unescoUrl,
    this.componentsJson,
    this.attribution,
    bool? isComponent,
    this.externalImageUrl,
    this.sourceReference,
    this.architecturalStyle,
    this.historicalSignificance,
    this.coverImageStoragePath,
    bool? isActive,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : country = country ?? 'India',
       geofenceRadiusMeters = geofenceRadiusMeters ?? 150.0,
       isUnesco = isUnesco ?? false,
       isComponent = isComponent ?? false,
       isActive = isActive ?? true,
       isVerified = isVerified ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory HeritageSite({
    int? id,
    required String name,
    required String slug,
    required String description,
    required String city,
    String? district,
    String? taluka,
    required String state,
    String? country,
    required double latitude,
    required double longitude,
    double? geofenceRadiusMeters,
    String? era,
    required String category,
    String? protectionCategory,
    bool? isUnesco,
    String? unescoId,
    String? parentUnescoId,
    String? region,
    String? unescoCategory,
    int? yearInscribed,
    String? unescoUrl,
    String? componentsJson,
    String? attribution,
    bool? isComponent,
    String? externalImageUrl,
    String? sourceReference,
    String? architecturalStyle,
    String? historicalSignificance,
    String? coverImageStoragePath,
    bool? isActive,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _HeritageSiteImpl;

  factory HeritageSite.fromJson(Map<String, dynamic> jsonSerialization) {
    return HeritageSite(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      slug: jsonSerialization['slug'] as String,
      description: jsonSerialization['description'] as String,
      city: jsonSerialization['city'] as String,
      district: jsonSerialization['district'] as String?,
      taluka: jsonSerialization['taluka'] as String?,
      state: jsonSerialization['state'] as String,
      country: jsonSerialization['country'] as String?,
      latitude: (jsonSerialization['latitude'] as num).toDouble(),
      longitude: (jsonSerialization['longitude'] as num).toDouble(),
      geofenceRadiusMeters: (jsonSerialization['geofenceRadiusMeters'] as num?)
          ?.toDouble(),
      era: jsonSerialization['era'] as String?,
      category: jsonSerialization['category'] as String,
      protectionCategory: jsonSerialization['protectionCategory'] as String?,
      isUnesco: jsonSerialization['isUnesco'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isUnesco']),
      unescoId: jsonSerialization['unescoId'] as String?,
      parentUnescoId: jsonSerialization['parentUnescoId'] as String?,
      region: jsonSerialization['region'] as String?,
      unescoCategory: jsonSerialization['unescoCategory'] as String?,
      yearInscribed: jsonSerialization['yearInscribed'] as int?,
      unescoUrl: jsonSerialization['unescoUrl'] as String?,
      componentsJson: jsonSerialization['componentsJson'] as String?,
      attribution: jsonSerialization['attribution'] as String?,
      isComponent: jsonSerialization['isComponent'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isComponent']),
      externalImageUrl: jsonSerialization['externalImageUrl'] as String?,
      sourceReference: jsonSerialization['sourceReference'] as String?,
      architecturalStyle: jsonSerialization['architecturalStyle'] as String?,
      historicalSignificance:
          jsonSerialization['historicalSignificance'] as String?,
      coverImageStoragePath:
          jsonSerialization['coverImageStoragePath'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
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

  /// Name of the heritage site.
  String name;

  /// URL-friendly unique identifier.
  String slug;

  /// Curated description of the site.
  String description;

  /// City where the site is located.
  String city;

  /// District where the site is located.
  String? district;

  /// Taluka / tehsil where the site is located.
  String? taluka;

  /// State or province where the site is located.
  String state;

  /// Country where the site is located.
  String country;

  /// WGS84 latitude in decimal degrees.
  double latitude;

  /// WGS84 longitude in decimal degrees.
  double longitude;

  /// Geofence radius in meters for location-based discovery.
  double geofenceRadiusMeters;

  /// Historical era label (e.g., Mughal, Chola, Colonial).
  String? era;

  /// Site category (e.g., monument, temple, fort, cave, archaeological_site, museum, historic_structure).
  String category;

  /// Protection / verification classification (e.g., ASI Centrally Protected, State Protected).
  String? protectionCategory;

  /// Whether this site is UNESCO World Heritage inscribed.
  bool isUnesco;

  /// Official UNESCO World Heritage ID (or component ref like '569-001').
  String? unescoId;

  /// Parent UNESCO ID when this record is a component location.
  String? parentUnescoId;

  /// UNESCO geographic region (e.g., Europe and North America).
  String? region;

  /// UNESCO category: Cultural, Natural, or Mixed.
  String? unescoCategory;

  /// Year of UNESCO inscription.
  int? yearInscribed;

  /// Official UNESCO World Heritage reference URL.
  String? unescoUrl;

  /// JSON-encoded component locations metadata for multi-component properties.
  String? componentsJson;

  /// Source attribution and license (e.g., UNESCO CC BY-SA 4.0).
  String? attribution;

  /// Whether this record represents an individual component of a multi-component property.
  bool isComponent;

  /// Verified external image URL (e.g., UNESCO main image).
  String? externalImageUrl;

  /// Authoritative source reference for this site's metadata.
  String? sourceReference;

  /// Architectural style summary.
  String? architecturalStyle;

  /// Historical significance summary.
  String? historicalSignificance;

  /// Object storage reference path for the site cover image.
  String? coverImageStoragePath;

  /// Whether the site is active for gameplay.
  bool isActive;

  /// Whether site metadata and coordinates have been verified.
  bool isVerified;

  /// Creation timestamp.
  DateTime createdAt;

  /// Last update timestamp.
  DateTime updatedAt;

  /// Returns a shallow copy of this [HeritageSite]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HeritageSite copyWith({
    int? id,
    String? name,
    String? slug,
    String? description,
    String? city,
    String? district,
    String? taluka,
    String? state,
    String? country,
    double? latitude,
    double? longitude,
    double? geofenceRadiusMeters,
    String? era,
    String? category,
    String? protectionCategory,
    bool? isUnesco,
    String? unescoId,
    String? parentUnescoId,
    String? region,
    String? unescoCategory,
    int? yearInscribed,
    String? unescoUrl,
    String? componentsJson,
    String? attribution,
    bool? isComponent,
    String? externalImageUrl,
    String? sourceReference,
    String? architecturalStyle,
    String? historicalSignificance,
    String? coverImageStoragePath,
    bool? isActive,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritageSite',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'city': city,
      if (district != null) 'district': district,
      if (taluka != null) 'taluka': taluka,
      'state': state,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'geofenceRadiusMeters': geofenceRadiusMeters,
      if (era != null) 'era': era,
      'category': category,
      if (protectionCategory != null) 'protectionCategory': protectionCategory,
      'isUnesco': isUnesco,
      if (unescoId != null) 'unescoId': unescoId,
      if (parentUnescoId != null) 'parentUnescoId': parentUnescoId,
      if (region != null) 'region': region,
      if (unescoCategory != null) 'unescoCategory': unescoCategory,
      if (yearInscribed != null) 'yearInscribed': yearInscribed,
      if (unescoUrl != null) 'unescoUrl': unescoUrl,
      if (componentsJson != null) 'componentsJson': componentsJson,
      if (attribution != null) 'attribution': attribution,
      'isComponent': isComponent,
      if (externalImageUrl != null) 'externalImageUrl': externalImageUrl,
      if (sourceReference != null) 'sourceReference': sourceReference,
      if (architecturalStyle != null) 'architecturalStyle': architecturalStyle,
      if (historicalSignificance != null)
        'historicalSignificance': historicalSignificance,
      if (coverImageStoragePath != null)
        'coverImageStoragePath': coverImageStoragePath,
      'isActive': isActive,
      'isVerified': isVerified,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritageSite',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'city': city,
      if (district != null) 'district': district,
      if (taluka != null) 'taluka': taluka,
      'state': state,
      'country': country,
      'latitude': latitude,
      'longitude': longitude,
      'geofenceRadiusMeters': geofenceRadiusMeters,
      if (era != null) 'era': era,
      'category': category,
      if (protectionCategory != null) 'protectionCategory': protectionCategory,
      'isUnesco': isUnesco,
      if (unescoId != null) 'unescoId': unescoId,
      if (parentUnescoId != null) 'parentUnescoId': parentUnescoId,
      if (region != null) 'region': region,
      if (unescoCategory != null) 'unescoCategory': unescoCategory,
      if (yearInscribed != null) 'yearInscribed': yearInscribed,
      if (unescoUrl != null) 'unescoUrl': unescoUrl,
      if (componentsJson != null) 'componentsJson': componentsJson,
      if (attribution != null) 'attribution': attribution,
      'isComponent': isComponent,
      if (externalImageUrl != null) 'externalImageUrl': externalImageUrl,
      if (sourceReference != null) 'sourceReference': sourceReference,
      if (architecturalStyle != null) 'architecturalStyle': architecturalStyle,
      if (historicalSignificance != null)
        'historicalSignificance': historicalSignificance,
      if (coverImageStoragePath != null)
        'coverImageStoragePath': coverImageStoragePath,
      'isActive': isActive,
      'isVerified': isVerified,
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

class _HeritageSiteImpl extends HeritageSite {
  _HeritageSiteImpl({
    int? id,
    required String name,
    required String slug,
    required String description,
    required String city,
    String? district,
    String? taluka,
    required String state,
    String? country,
    required double latitude,
    required double longitude,
    double? geofenceRadiusMeters,
    String? era,
    required String category,
    String? protectionCategory,
    bool? isUnesco,
    String? unescoId,
    String? parentUnescoId,
    String? region,
    String? unescoCategory,
    int? yearInscribed,
    String? unescoUrl,
    String? componentsJson,
    String? attribution,
    bool? isComponent,
    String? externalImageUrl,
    String? sourceReference,
    String? architecturalStyle,
    String? historicalSignificance,
    String? coverImageStoragePath,
    bool? isActive,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         name: name,
         slug: slug,
         description: description,
         city: city,
         district: district,
         taluka: taluka,
         state: state,
         country: country,
         latitude: latitude,
         longitude: longitude,
         geofenceRadiusMeters: geofenceRadiusMeters,
         era: era,
         category: category,
         protectionCategory: protectionCategory,
         isUnesco: isUnesco,
         unescoId: unescoId,
         parentUnescoId: parentUnescoId,
         region: region,
         unescoCategory: unescoCategory,
         yearInscribed: yearInscribed,
         unescoUrl: unescoUrl,
         componentsJson: componentsJson,
         attribution: attribution,
         isComponent: isComponent,
         externalImageUrl: externalImageUrl,
         sourceReference: sourceReference,
         architecturalStyle: architecturalStyle,
         historicalSignificance: historicalSignificance,
         coverImageStoragePath: coverImageStoragePath,
         isActive: isActive,
         isVerified: isVerified,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [HeritageSite]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HeritageSite copyWith({
    Object? id = _Undefined,
    String? name,
    String? slug,
    String? description,
    String? city,
    Object? district = _Undefined,
    Object? taluka = _Undefined,
    String? state,
    String? country,
    double? latitude,
    double? longitude,
    double? geofenceRadiusMeters,
    Object? era = _Undefined,
    String? category,
    Object? protectionCategory = _Undefined,
    bool? isUnesco,
    Object? unescoId = _Undefined,
    Object? parentUnescoId = _Undefined,
    Object? region = _Undefined,
    Object? unescoCategory = _Undefined,
    Object? yearInscribed = _Undefined,
    Object? unescoUrl = _Undefined,
    Object? componentsJson = _Undefined,
    Object? attribution = _Undefined,
    bool? isComponent,
    Object? externalImageUrl = _Undefined,
    Object? sourceReference = _Undefined,
    Object? architecturalStyle = _Undefined,
    Object? historicalSignificance = _Undefined,
    Object? coverImageStoragePath = _Undefined,
    bool? isActive,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HeritageSite(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      city: city ?? this.city,
      district: district is String? ? district : this.district,
      taluka: taluka is String? ? taluka : this.taluka,
      state: state ?? this.state,
      country: country ?? this.country,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      geofenceRadiusMeters: geofenceRadiusMeters ?? this.geofenceRadiusMeters,
      era: era is String? ? era : this.era,
      category: category ?? this.category,
      protectionCategory: protectionCategory is String?
          ? protectionCategory
          : this.protectionCategory,
      isUnesco: isUnesco ?? this.isUnesco,
      unescoId: unescoId is String? ? unescoId : this.unescoId,
      parentUnescoId: parentUnescoId is String?
          ? parentUnescoId
          : this.parentUnescoId,
      region: region is String? ? region : this.region,
      unescoCategory: unescoCategory is String?
          ? unescoCategory
          : this.unescoCategory,
      yearInscribed: yearInscribed is int? ? yearInscribed : this.yearInscribed,
      unescoUrl: unescoUrl is String? ? unescoUrl : this.unescoUrl,
      componentsJson: componentsJson is String?
          ? componentsJson
          : this.componentsJson,
      attribution: attribution is String? ? attribution : this.attribution,
      isComponent: isComponent ?? this.isComponent,
      externalImageUrl: externalImageUrl is String?
          ? externalImageUrl
          : this.externalImageUrl,
      sourceReference: sourceReference is String?
          ? sourceReference
          : this.sourceReference,
      architecturalStyle: architecturalStyle is String?
          ? architecturalStyle
          : this.architecturalStyle,
      historicalSignificance: historicalSignificance is String?
          ? historicalSignificance
          : this.historicalSignificance,
      coverImageStoragePath: coverImageStoragePath is String?
          ? coverImageStoragePath
          : this.coverImageStoragePath,
      isActive: isActive ?? this.isActive,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
