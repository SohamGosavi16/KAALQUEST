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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

/// A discoverable heritage site with geolocation and geofence radius.
abstract class HeritageSite
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isUnesco']),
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isComponent']),
      externalImageUrl: jsonSerialization['externalImageUrl'] as String?,
      sourceReference: jsonSerialization['sourceReference'] as String?,
      architecturalStyle: jsonSerialization['architecturalStyle'] as String?,
      historicalSignificance:
          jsonSerialization['historicalSignificance'] as String?,
      coverImageStoragePath:
          jsonSerialization['coverImageStoragePath'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      isVerified: jsonSerialization['isVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isVerified']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = HeritageSiteTable();

  static const db = HeritageSiteRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HeritageSite]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static HeritageSiteInclude include() {
    return HeritageSiteInclude._();
  }

  static HeritageSiteIncludeList includeList({
    _is.WhereExpressionBuilder<HeritageSiteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageSiteTable>? orderBy,
    _is.OrderByListBuilder<HeritageSiteTable>? orderByList,
    HeritageSiteInclude? include,
  }) {
    return HeritageSiteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HeritageSite.t),
      orderByList: orderByList?.call(HeritageSite.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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

class HeritageSiteUpdateTable extends _is.UpdateTable<HeritageSiteTable> {
  HeritageSiteUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> city(String value) => _is.ColumnValue(
    table.city,
    value,
  );

  _is.ColumnValue<String, String> district(String? value) => _is.ColumnValue(
    table.district,
    value,
  );

  _is.ColumnValue<String, String> taluka(String? value) => _is.ColumnValue(
    table.taluka,
    value,
  );

  _is.ColumnValue<String, String> state(String value) => _is.ColumnValue(
    table.state,
    value,
  );

  _is.ColumnValue<String, String> country(String value) => _is.ColumnValue(
    table.country,
    value,
  );

  _is.ColumnValue<double, double> latitude(double value) => _is.ColumnValue(
    table.latitude,
    value,
  );

  _is.ColumnValue<double, double> longitude(double value) => _is.ColumnValue(
    table.longitude,
    value,
  );

  _is.ColumnValue<double, double> geofenceRadiusMeters(double value) =>
      _is.ColumnValue(
        table.geofenceRadiusMeters,
        value,
      );

  _is.ColumnValue<String, String> era(String? value) => _is.ColumnValue(
    table.era,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> protectionCategory(String? value) =>
      _is.ColumnValue(
        table.protectionCategory,
        value,
      );

  _is.ColumnValue<bool, bool> isUnesco(bool value) => _is.ColumnValue(
    table.isUnesco,
    value,
  );

  _is.ColumnValue<String, String> unescoId(String? value) => _is.ColumnValue(
    table.unescoId,
    value,
  );

  _is.ColumnValue<String, String> parentUnescoId(String? value) =>
      _is.ColumnValue(
        table.parentUnescoId,
        value,
      );

  _is.ColumnValue<String, String> region(String? value) => _is.ColumnValue(
    table.region,
    value,
  );

  _is.ColumnValue<String, String> unescoCategory(String? value) =>
      _is.ColumnValue(
        table.unescoCategory,
        value,
      );

  _is.ColumnValue<int, int> yearInscribed(int? value) => _is.ColumnValue(
    table.yearInscribed,
    value,
  );

  _is.ColumnValue<String, String> unescoUrl(String? value) => _is.ColumnValue(
    table.unescoUrl,
    value,
  );

  _is.ColumnValue<String, String> componentsJson(String? value) =>
      _is.ColumnValue(
        table.componentsJson,
        value,
      );

  _is.ColumnValue<String, String> attribution(String? value) => _is.ColumnValue(
    table.attribution,
    value,
  );

  _is.ColumnValue<bool, bool> isComponent(bool value) => _is.ColumnValue(
    table.isComponent,
    value,
  );

  _is.ColumnValue<String, String> externalImageUrl(String? value) =>
      _is.ColumnValue(
        table.externalImageUrl,
        value,
      );

  _is.ColumnValue<String, String> sourceReference(String? value) =>
      _is.ColumnValue(
        table.sourceReference,
        value,
      );

  _is.ColumnValue<String, String> architecturalStyle(String? value) =>
      _is.ColumnValue(
        table.architecturalStyle,
        value,
      );

  _is.ColumnValue<String, String> historicalSignificance(String? value) =>
      _is.ColumnValue(
        table.historicalSignificance,
        value,
      );

  _is.ColumnValue<String, String> coverImageStoragePath(String? value) =>
      _is.ColumnValue(
        table.coverImageStoragePath,
        value,
      );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<bool, bool> isVerified(bool value) => _is.ColumnValue(
    table.isVerified,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class HeritageSiteTable extends _is.Table<int?> {
  HeritageSiteTable({super.tableRelation})
    : super(tableName: 'heritage_sites') {
    updateTable = HeritageSiteUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    slug = _is.ColumnString(
      'slug',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    city = _is.ColumnString(
      'city',
      this,
    );
    district = _is.ColumnString(
      'district',
      this,
    );
    taluka = _is.ColumnString(
      'taluka',
      this,
    );
    state = _is.ColumnString(
      'state',
      this,
    );
    country = _is.ColumnString(
      'country',
      this,
      hasDefault: true,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    geofenceRadiusMeters = _is.ColumnDouble(
      'geofenceRadiusMeters',
      this,
      hasDefault: true,
    );
    era = _is.ColumnString(
      'era',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    protectionCategory = _is.ColumnString(
      'protectionCategory',
      this,
    );
    isUnesco = _is.ColumnBool(
      'isUnesco',
      this,
      hasDefault: true,
    );
    unescoId = _is.ColumnString(
      'unescoId',
      this,
    );
    parentUnescoId = _is.ColumnString(
      'parentUnescoId',
      this,
    );
    region = _is.ColumnString(
      'region',
      this,
    );
    unescoCategory = _is.ColumnString(
      'unescoCategory',
      this,
    );
    yearInscribed = _is.ColumnInt(
      'yearInscribed',
      this,
    );
    unescoUrl = _is.ColumnString(
      'unescoUrl',
      this,
    );
    componentsJson = _is.ColumnString(
      'componentsJson',
      this,
    );
    attribution = _is.ColumnString(
      'attribution',
      this,
    );
    isComponent = _is.ColumnBool(
      'isComponent',
      this,
      hasDefault: true,
    );
    externalImageUrl = _is.ColumnString(
      'externalImageUrl',
      this,
    );
    sourceReference = _is.ColumnString(
      'sourceReference',
      this,
    );
    architecturalStyle = _is.ColumnString(
      'architecturalStyle',
      this,
    );
    historicalSignificance = _is.ColumnString(
      'historicalSignificance',
      this,
    );
    coverImageStoragePath = _is.ColumnString(
      'coverImageStoragePath',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    isVerified = _is.ColumnBool(
      'isVerified',
      this,
      hasDefault: true,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final HeritageSiteUpdateTable updateTable;

  /// Name of the heritage site.
  late final _is.ColumnString name;

  /// URL-friendly unique identifier.
  late final _is.ColumnString slug;

  /// Curated description of the site.
  late final _is.ColumnString description;

  /// City where the site is located.
  late final _is.ColumnString city;

  /// District where the site is located.
  late final _is.ColumnString district;

  /// Taluka / tehsil where the site is located.
  late final _is.ColumnString taluka;

  /// State or province where the site is located.
  late final _is.ColumnString state;

  /// Country where the site is located.
  late final _is.ColumnString country;

  /// WGS84 latitude in decimal degrees.
  late final _is.ColumnDouble latitude;

  /// WGS84 longitude in decimal degrees.
  late final _is.ColumnDouble longitude;

  /// Geofence radius in meters for location-based discovery.
  late final _is.ColumnDouble geofenceRadiusMeters;

  /// Historical era label (e.g., Mughal, Chola, Colonial).
  late final _is.ColumnString era;

  /// Site category (e.g., monument, temple, fort, cave, archaeological_site, museum, historic_structure).
  late final _is.ColumnString category;

  /// Protection / verification classification (e.g., ASI Centrally Protected, State Protected).
  late final _is.ColumnString protectionCategory;

  /// Whether this site is UNESCO World Heritage inscribed.
  late final _is.ColumnBool isUnesco;

  /// Official UNESCO World Heritage ID (or component ref like '569-001').
  late final _is.ColumnString unescoId;

  /// Parent UNESCO ID when this record is a component location.
  late final _is.ColumnString parentUnescoId;

  /// UNESCO geographic region (e.g., Europe and North America).
  late final _is.ColumnString region;

  /// UNESCO category: Cultural, Natural, or Mixed.
  late final _is.ColumnString unescoCategory;

  /// Year of UNESCO inscription.
  late final _is.ColumnInt yearInscribed;

  /// Official UNESCO World Heritage reference URL.
  late final _is.ColumnString unescoUrl;

  /// JSON-encoded component locations metadata for multi-component properties.
  late final _is.ColumnString componentsJson;

  /// Source attribution and license (e.g., UNESCO CC BY-SA 4.0).
  late final _is.ColumnString attribution;

  /// Whether this record represents an individual component of a multi-component property.
  late final _is.ColumnBool isComponent;

  /// Verified external image URL (e.g., UNESCO main image).
  late final _is.ColumnString externalImageUrl;

  /// Authoritative source reference for this site's metadata.
  late final _is.ColumnString sourceReference;

  /// Architectural style summary.
  late final _is.ColumnString architecturalStyle;

  /// Historical significance summary.
  late final _is.ColumnString historicalSignificance;

  /// Object storage reference path for the site cover image.
  late final _is.ColumnString coverImageStoragePath;

  /// Whether the site is active for gameplay.
  late final _is.ColumnBool isActive;

  /// Whether site metadata and coordinates have been verified.
  late final _is.ColumnBool isVerified;

  /// Creation timestamp.
  late final _is.ColumnDateTime createdAt;

  /// Last update timestamp.
  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    slug,
    description,
    city,
    district,
    taluka,
    state,
    country,
    latitude,
    longitude,
    geofenceRadiusMeters,
    era,
    category,
    protectionCategory,
    isUnesco,
    unescoId,
    parentUnescoId,
    region,
    unescoCategory,
    yearInscribed,
    unescoUrl,
    componentsJson,
    attribution,
    isComponent,
    externalImageUrl,
    sourceReference,
    architecturalStyle,
    historicalSignificance,
    coverImageStoragePath,
    isActive,
    isVerified,
    createdAt,
    updatedAt,
  ];
}

class HeritageSiteInclude extends _is.IncludeObject {
  HeritageSiteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HeritageSite.t;
}

class HeritageSiteIncludeList extends _is.IncludeList {
  HeritageSiteIncludeList._({
    _is.WhereExpressionBuilder<HeritageSiteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HeritageSite.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HeritageSite.t;
}

class HeritageSiteRepository {
  const HeritageSiteRepository._();

  /// Returns a list of [HeritageSite]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<HeritageSite>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageSiteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageSiteTable>? orderBy,
    _is.OrderByListBuilder<HeritageSiteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HeritageSite>(
      where: where?.call(HeritageSite.t),
      orderBy: orderBy?.call(HeritageSite.t),
      orderByList: orderByList?.call(HeritageSite.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HeritageSite]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `HeritageSite.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<HeritageSite>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageSiteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageSiteTable>? orderBy,
    _is.OrderByListBuilder<HeritageSiteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HeritageSite>(
      where: where?.call(HeritageSite.t),
      orderBy: orderBy?.call(HeritageSite.t),
      orderByList: orderByList?.call(HeritageSite.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HeritageSite] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<HeritageSite?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageSiteTable>? where,
    int? offset,
    _is.OrderByBuilder<HeritageSiteTable>? orderBy,
    _is.OrderByListBuilder<HeritageSiteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HeritageSite>(
      where: where?.call(HeritageSite.t),
      orderBy: orderBy?.call(HeritageSite.t),
      orderByList: orderByList?.call(HeritageSite.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HeritageSite] by its [id] or null if no such row exists.
  Future<HeritageSite?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HeritageSite>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HeritageSite]s in the list and returns the inserted rows.
  ///
  /// The returned [HeritageSite]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageSite>> insert(
    _is.DatabaseSession session,
    List<HeritageSite> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HeritageSite>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HeritageSite] and returns the inserted row.
  ///
  /// The returned [HeritageSite] will have its `id` field set.
  Future<HeritageSite> insertRow(
    _is.DatabaseSession session,
    HeritageSite row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HeritageSite>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HeritageSite]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [HeritageSite]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageSite>> upsert(
    _is.DatabaseSession session,
    List<HeritageSite> rows, {
    required _is.ColumnSelections<HeritageSiteTable> conflictColumns,
    _is.ColumnSelections<HeritageSiteTable>? updateColumns,
    _is.WhereExpressionBuilder<HeritageSiteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HeritageSite>(
      rows,
      conflictColumns: conflictColumns(HeritageSite.t),
      updateColumns: updateColumns?.call(HeritageSite.t),
      updateWhere: updateWhere?.call(HeritageSite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HeritageSite] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [HeritageSite] will have its `id` field set.
  Future<HeritageSite?> upsertRow(
    _is.DatabaseSession session,
    HeritageSite row, {
    required _is.ColumnSelections<HeritageSiteTable> conflictColumns,
    _is.ColumnSelections<HeritageSiteTable>? updateColumns,
    _is.WhereExpressionBuilder<HeritageSiteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HeritageSite>(
      row,
      conflictColumns: conflictColumns(HeritageSite.t),
      updateColumns: updateColumns?.call(HeritageSite.t),
      updateWhere: updateWhere?.call(HeritageSite.t),
      transaction: transaction,
    );
  }

  /// Updates all [HeritageSite]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageSite>> update(
    _is.DatabaseSession session,
    List<HeritageSite> rows, {
    _is.ColumnSelections<HeritageSiteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HeritageSite>(
      rows,
      columns: columns?.call(HeritageSite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HeritageSite]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HeritageSite> updateRow(
    _is.DatabaseSession session,
    HeritageSite row, {
    _is.ColumnSelections<HeritageSiteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HeritageSite>(
      row,
      columns: columns?.call(HeritageSite.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HeritageSite] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HeritageSite?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HeritageSiteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HeritageSite>(
      id,
      columnValues: columnValues(HeritageSite.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HeritageSite]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageSite>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HeritageSiteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HeritageSiteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageSiteTable>? orderBy,
    _is.OrderByListBuilder<HeritageSiteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HeritageSite>(
      columnValues: columnValues(HeritageSite.t.updateTable),
      where: where(HeritageSite.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HeritageSite.t),
      orderByList: orderByList?.call(HeritageSite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HeritageSite]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageSite>> delete(
    _is.DatabaseSession session,
    List<HeritageSite> rows, {
    _is.OrderByBuilder<HeritageSiteTable>? orderBy,
    _is.OrderByListBuilder<HeritageSiteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HeritageSite>(
      rows,
      orderBy: orderBy?.call(HeritageSite.t),
      orderByList: orderByList?.call(HeritageSite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HeritageSite].
  Future<HeritageSite> deleteRow(
    _is.DatabaseSession session,
    HeritageSite row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HeritageSite>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageSite>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HeritageSiteTable> where,
    _is.OrderByBuilder<HeritageSiteTable>? orderBy,
    _is.OrderByListBuilder<HeritageSiteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HeritageSite>(
      where: where(HeritageSite.t),
      orderBy: orderBy?.call(HeritageSite.t),
      orderByList: orderByList?.call(HeritageSite.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageSiteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HeritageSite>(
      where: where?.call(HeritageSite.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HeritageSite] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HeritageSiteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HeritageSite>(
      where: where(HeritageSite.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
