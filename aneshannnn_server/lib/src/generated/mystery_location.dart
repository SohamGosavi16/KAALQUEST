/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:aneshannnn_server/src/generated/protocol.dart' as _i5437qzf;
import 'package:serverpod/serverpod.dart' as _is;
import 'heritage_site.dart' as _imovpp2i;

/// Catalogue entry for a Street View mystery location linked to a HeritageSite.
abstract class MysteryLocation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
          : _i5437qzf.Protocol().deserialize<_imovpp2i.HeritageSite>(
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
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPanoramic']),
      imageryDate: jsonSerialization['imageryDate'] as String?,
      isStreetViewVerified: jsonSerialization['isStreetViewVerified'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isStreetViewVerified'],
            ),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = MysteryLocationTable();

  static const db = MysteryLocationRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MysteryLocation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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

  static MysteryLocationInclude include({
    _imovpp2i.HeritageSiteInclude? heritageSite,
  }) {
    return MysteryLocationInclude._(heritageSite: heritageSite);
  }

  static MysteryLocationIncludeList includeList({
    _is.WhereExpressionBuilder<MysteryLocationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MysteryLocationTable>? orderBy,
    _is.OrderByListBuilder<MysteryLocationTable>? orderByList,
    MysteryLocationInclude? include,
  }) {
    return MysteryLocationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MysteryLocation.t),
      orderByList: orderByList?.call(MysteryLocation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedMysteryLocation$heritageSite extends _is.UndefinedSentinel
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
  @_is.useResult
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
      heritageSite: heritageSite is _is.UndefinedSentinel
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

class MysteryLocationUpdateTable extends _is.UpdateTable<MysteryLocationTable> {
  MysteryLocationUpdateTable(super.table);

  _is.ColumnValue<int, int> heritageSiteId(int value) => _is.ColumnValue(
    table.heritageSiteId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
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

  _is.ColumnValue<String, String> panoramaId(String? value) => _is.ColumnValue(
    table.panoramaId,
    value,
  );

  _is.ColumnValue<String, String> imagerySource(String? value) =>
      _is.ColumnValue(
        table.imagerySource,
        value,
      );

  _is.ColumnValue<String, String> mapillaryImageId(String? value) =>
      _is.ColumnValue(
        table.mapillaryImageId,
        value,
      );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<String, String> attribution(String? value) => _is.ColumnValue(
    table.attribution,
    value,
  );

  _is.ColumnValue<bool, bool> isPanoramic(bool value) => _is.ColumnValue(
    table.isPanoramic,
    value,
  );

  _is.ColumnValue<String, String> imageryDate(String? value) => _is.ColumnValue(
    table.imageryDate,
    value,
  );

  _is.ColumnValue<bool, bool> isStreetViewVerified(bool value) =>
      _is.ColumnValue(
        table.isStreetViewVerified,
        value,
      );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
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

class MysteryLocationTable extends _is.Table<int?> {
  MysteryLocationTable({super.tableRelation})
    : super(tableName: 'mystery_locations') {
    updateTable = MysteryLocationUpdateTable(this);
    heritageSiteId = _is.ColumnInt(
      'heritageSiteId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    latitude = _is.ColumnDouble(
      'latitude',
      this,
    );
    longitude = _is.ColumnDouble(
      'longitude',
      this,
    );
    panoramaId = _is.ColumnString(
      'panoramaId',
      this,
    );
    imagerySource = _is.ColumnString(
      'imagerySource',
      this,
    );
    mapillaryImageId = _is.ColumnString(
      'mapillaryImageId',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    attribution = _is.ColumnString(
      'attribution',
      this,
    );
    isPanoramic = _is.ColumnBool(
      'isPanoramic',
      this,
      hasDefault: true,
    );
    imageryDate = _is.ColumnString(
      'imageryDate',
      this,
    );
    isStreetViewVerified = _is.ColumnBool(
      'isStreetViewVerified',
      this,
      hasDefault: true,
    );
    isActive = _is.ColumnBool(
      'isActive',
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

  late final MysteryLocationUpdateTable updateTable;

  late final _is.ColumnInt heritageSiteId;

  _imovpp2i.HeritageSiteTable? _heritageSite;

  late final _is.ColumnString title;

  late final _is.ColumnDouble latitude;

  late final _is.ColumnDouble longitude;

  late final _is.ColumnString panoramaId;

  late final _is.ColumnString imagerySource;

  late final _is.ColumnString mapillaryImageId;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnString attribution;

  late final _is.ColumnBool isPanoramic;

  late final _is.ColumnString imageryDate;

  late final _is.ColumnBool isStreetViewVerified;

  late final _is.ColumnBool isActive;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _imovpp2i.HeritageSiteTable get heritageSite {
    if (_heritageSite != null) return _heritageSite!;
    _heritageSite = _is.createRelationTable(
      relationFieldName: 'heritageSite',
      field: MysteryLocation.t.heritageSiteId,
      foreignField: _imovpp2i.HeritageSite.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _imovpp2i.HeritageSiteTable(tableRelation: foreignTableRelation),
    );
    return _heritageSite!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    heritageSiteId,
    title,
    latitude,
    longitude,
    panoramaId,
    imagerySource,
    mapillaryImageId,
    imageUrl,
    attribution,
    isPanoramic,
    imageryDate,
    isStreetViewVerified,
    isActive,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'heritageSite') {
      return heritageSite;
    }
    return null;
  }
}

class MysteryLocationInclude extends _is.IncludeObject {
  MysteryLocationInclude._({_imovpp2i.HeritageSiteInclude? heritageSite}) {
    _heritageSite = heritageSite;
  }

  _imovpp2i.HeritageSiteInclude? _heritageSite;

  @override
  Map<String, _is.Include?> get includes => {'heritageSite': _heritageSite};

  @override
  _is.Table<int?> get table => MysteryLocation.t;
}

class MysteryLocationIncludeList extends _is.IncludeList {
  MysteryLocationIncludeList._({
    _is.WhereExpressionBuilder<MysteryLocationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MysteryLocation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MysteryLocation.t;
}

class MysteryLocationRepository {
  const MysteryLocationRepository._();

  final attachRow = const MysteryLocationAttachRowRepository._();

  /// Returns a list of [MysteryLocation]s matching the given query parameters.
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
  Future<List<MysteryLocation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MysteryLocationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MysteryLocationTable>? orderBy,
    _is.OrderByListBuilder<MysteryLocationTable>? orderByList,
    _is.Transaction? transaction,
    MysteryLocationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MysteryLocation>(
      where: where?.call(MysteryLocation.t),
      orderBy: orderBy?.call(MysteryLocation.t),
      orderByList: orderByList?.call(MysteryLocation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MysteryLocation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MysteryLocation.t`.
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
  _ida.Stream<List<MysteryLocation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MysteryLocationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MysteryLocationTable>? orderBy,
    _is.OrderByListBuilder<MysteryLocationTable>? orderByList,
    MysteryLocationInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MysteryLocation>(
      where: where?.call(MysteryLocation.t),
      orderBy: orderBy?.call(MysteryLocation.t),
      orderByList: orderByList?.call(MysteryLocation.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MysteryLocation] matching the given query parameters.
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
  Future<MysteryLocation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MysteryLocationTable>? where,
    int? offset,
    _is.OrderByBuilder<MysteryLocationTable>? orderBy,
    _is.OrderByListBuilder<MysteryLocationTable>? orderByList,
    _is.Transaction? transaction,
    MysteryLocationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MysteryLocation>(
      where: where?.call(MysteryLocation.t),
      orderBy: orderBy?.call(MysteryLocation.t),
      orderByList: orderByList?.call(MysteryLocation.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MysteryLocation] by its [id] or null if no such row exists.
  Future<MysteryLocation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    MysteryLocationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MysteryLocation>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MysteryLocation]s in the list and returns the inserted rows.
  ///
  /// The returned [MysteryLocation]s will have their `id` fields set.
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
  Future<List<MysteryLocation>> insert(
    _is.DatabaseSession session,
    List<MysteryLocation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MysteryLocation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MysteryLocation] and returns the inserted row.
  ///
  /// The returned [MysteryLocation] will have its `id` field set.
  Future<MysteryLocation> insertRow(
    _is.DatabaseSession session,
    MysteryLocation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MysteryLocation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MysteryLocation]s in the list and returns the resulting rows.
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
  /// The returned [MysteryLocation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MysteryLocation>> upsert(
    _is.DatabaseSession session,
    List<MysteryLocation> rows, {
    required _is.ColumnSelections<MysteryLocationTable> conflictColumns,
    _is.ColumnSelections<MysteryLocationTable>? updateColumns,
    _is.WhereExpressionBuilder<MysteryLocationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MysteryLocation>(
      rows,
      conflictColumns: conflictColumns(MysteryLocation.t),
      updateColumns: updateColumns?.call(MysteryLocation.t),
      updateWhere: updateWhere?.call(MysteryLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MysteryLocation] and returns the resulting row.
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
  /// The returned [MysteryLocation] will have its `id` field set.
  Future<MysteryLocation?> upsertRow(
    _is.DatabaseSession session,
    MysteryLocation row, {
    required _is.ColumnSelections<MysteryLocationTable> conflictColumns,
    _is.ColumnSelections<MysteryLocationTable>? updateColumns,
    _is.WhereExpressionBuilder<MysteryLocationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MysteryLocation>(
      row,
      conflictColumns: conflictColumns(MysteryLocation.t),
      updateColumns: updateColumns?.call(MysteryLocation.t),
      updateWhere: updateWhere?.call(MysteryLocation.t),
      transaction: transaction,
    );
  }

  /// Updates all [MysteryLocation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MysteryLocation>> update(
    _is.DatabaseSession session,
    List<MysteryLocation> rows, {
    _is.ColumnSelections<MysteryLocationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MysteryLocation>(
      rows,
      columns: columns?.call(MysteryLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MysteryLocation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MysteryLocation> updateRow(
    _is.DatabaseSession session,
    MysteryLocation row, {
    _is.ColumnSelections<MysteryLocationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MysteryLocation>(
      row,
      columns: columns?.call(MysteryLocation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MysteryLocation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MysteryLocation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MysteryLocationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MysteryLocation>(
      id,
      columnValues: columnValues(MysteryLocation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MysteryLocation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MysteryLocation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MysteryLocationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MysteryLocationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MysteryLocationTable>? orderBy,
    _is.OrderByListBuilder<MysteryLocationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MysteryLocation>(
      columnValues: columnValues(MysteryLocation.t.updateTable),
      where: where(MysteryLocation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MysteryLocation.t),
      orderByList: orderByList?.call(MysteryLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MysteryLocation]s in the list and returns the deleted rows.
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
  Future<List<MysteryLocation>> delete(
    _is.DatabaseSession session,
    List<MysteryLocation> rows, {
    _is.OrderByBuilder<MysteryLocationTable>? orderBy,
    _is.OrderByListBuilder<MysteryLocationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MysteryLocation>(
      rows,
      orderBy: orderBy?.call(MysteryLocation.t),
      orderByList: orderByList?.call(MysteryLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MysteryLocation].
  Future<MysteryLocation> deleteRow(
    _is.DatabaseSession session,
    MysteryLocation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MysteryLocation>(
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
  Future<List<MysteryLocation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MysteryLocationTable> where,
    _is.OrderByBuilder<MysteryLocationTable>? orderBy,
    _is.OrderByListBuilder<MysteryLocationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MysteryLocation>(
      where: where(MysteryLocation.t),
      orderBy: orderBy?.call(MysteryLocation.t),
      orderByList: orderByList?.call(MysteryLocation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MysteryLocationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MysteryLocation>(
      where: where?.call(MysteryLocation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MysteryLocation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MysteryLocationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MysteryLocation>(
      where: where(MysteryLocation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class MysteryLocationAttachRowRepository {
  const MysteryLocationAttachRowRepository._();

  /// Creates a relation between the given [MysteryLocation] and [HeritageSite]
  /// by setting the [MysteryLocation]'s foreign key `heritageSiteId` to refer to the [HeritageSite].
  Future<void> heritageSite(
    _is.DatabaseSession session,
    MysteryLocation mysteryLocation,
    _imovpp2i.HeritageSite heritageSite, {
    _is.Transaction? transaction,
  }) async {
    if (mysteryLocation.id == null) {
      throw ArgumentError.notNull('mysteryLocation.id');
    }
    if (heritageSite.id == null) {
      throw ArgumentError.notNull('heritageSite.id');
    }

    var $mysteryLocation = mysteryLocation.copyWith(
      heritageSiteId: heritageSite.id,
    );
    await session.db.updateRow<MysteryLocation>(
      $mysteryLocation,
      columns: [MysteryLocation.t.heritageSiteId],
      transaction: transaction,
    );
  }
}
