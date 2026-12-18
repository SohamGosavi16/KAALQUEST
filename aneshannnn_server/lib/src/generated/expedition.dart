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
import 'expedition_status.dart' as _icnn8fl1;
import 'heritage_site.dart' as _imovpp2i;
import 'user_profile.dart' as _ir2mn8w1;

/// A multiplayer or solo expedition session at a heritage site.
abstract class Expedition
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Expedition._({
    this.id,
    required this.roomCode,
    required this.title,
    required this.heritageSiteId,
    this.heritageSite,
    required this.hostId,
    this.host,
    _icnn8fl1.ExpeditionStatus? status,
    int? maxMembers,
    bool? isPublic,
    this.startedAt,
    this.endedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _icnn8fl1.ExpeditionStatus.lobby,
       maxMembers = maxMembers ?? 6,
       isPublic = isPublic ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Expedition({
    int? id,
    required String roomCode,
    required String title,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required int hostId,
    _ir2mn8w1.UserProfile? host,
    _icnn8fl1.ExpeditionStatus? status,
    int? maxMembers,
    bool? isPublic,
    DateTime? startedAt,
    DateTime? endedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ExpeditionImpl;

  factory Expedition.fromJson(Map<String, dynamic> jsonSerialization) {
    return Expedition(
      id: jsonSerialization['id'] as int?,
      roomCode: jsonSerialization['roomCode'] as String,
      title: jsonSerialization['title'] as String,
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      heritageSite: jsonSerialization['heritageSite'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_imovpp2i.HeritageSite>(
              jsonSerialization['heritageSite'],
            ),
      hostId: jsonSerialization['hostId'] as int,
      host: jsonSerialization['host'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['host'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _icnn8fl1.ExpeditionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      maxMembers: jsonSerialization['maxMembers'] as int?,
      isPublic: jsonSerialization['isPublic'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPublic']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ExpeditionTable();

  static const db = ExpeditionRepository._();

  @override
  int? id;

  /// Unique room code used by players to join the expedition.
  String roomCode;

  /// Display title for the expedition.
  String title;

  int heritageSiteId;

  /// Target heritage site for this expedition.
  _imovpp2i.HeritageSite? heritageSite;

  int hostId;

  /// UserProfile who hosts and manages this expedition.
  _ir2mn8w1.UserProfile? host;

  /// Current lifecycle status of the expedition.
  _icnn8fl1.ExpeditionStatus status;

  /// Maximum number of concurrent members allowed.
  int maxMembers;

  /// Whether the expedition is discoverable in public lobbies.
  bool isPublic;

  /// Timestamp when the expedition transitioned to active.
  DateTime? startedAt;

  /// Timestamp when the expedition ended.
  DateTime? endedAt;

  /// Creation timestamp.
  DateTime createdAt;

  /// Last update timestamp.
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Expedition]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Expedition copyWith({
    int? id,
    String? roomCode,
    String? title,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedExpedition$heritageSite(),
    int? hostId,
    _ir2mn8w1.UserProfile? host = const _UndefinedExpedition$host(),
    _icnn8fl1.ExpeditionStatus? status,
    int? maxMembers,
    bool? isPublic,
    DateTime? startedAt = const _is.$UndefinedDateTime(),
    DateTime? endedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Expedition',
      if (id != null) 'id': id,
      'roomCode': roomCode,
      'title': title,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null) 'heritageSite': heritageSite?.toJson(),
      'hostId': hostId,
      if (host != null) 'host': host?.toJson(),
      'status': status.toJson(),
      'maxMembers': maxMembers,
      'isPublic': isPublic,
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Expedition',
      if (id != null) 'id': id,
      'roomCode': roomCode,
      'title': title,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null)
        'heritageSite': heritageSite?.toJsonForProtocol(),
      'hostId': hostId,
      if (host != null) 'host': host?.toJsonForProtocol(),
      'status': status.toJson(),
      'maxMembers': maxMembers,
      'isPublic': isPublic,
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ExpeditionInclude include({
    _imovpp2i.HeritageSiteInclude? heritageSite,
    _ir2mn8w1.UserProfileInclude? host,
  }) {
    return ExpeditionInclude._(
      heritageSite: heritageSite,
      host: host,
    );
  }

  static ExpeditionIncludeList includeList({
    _is.WhereExpressionBuilder<ExpeditionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionTable>? orderByList,
    ExpeditionInclude? include,
  }) {
    return ExpeditionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Expedition.t),
      orderByList: orderByList?.call(Expedition.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedExpedition$heritageSite extends _is.UndefinedSentinel
    implements _imovpp2i.HeritageSite {
  const _UndefinedExpedition$heritageSite();
}

class _UndefinedExpedition$host extends _is.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedExpedition$host();
}

class _ExpeditionImpl extends Expedition {
  _ExpeditionImpl({
    int? id,
    required String roomCode,
    required String title,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required int hostId,
    _ir2mn8w1.UserProfile? host,
    _icnn8fl1.ExpeditionStatus? status,
    int? maxMembers,
    bool? isPublic,
    DateTime? startedAt,
    DateTime? endedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         roomCode: roomCode,
         title: title,
         heritageSiteId: heritageSiteId,
         heritageSite: heritageSite,
         hostId: hostId,
         host: host,
         status: status,
         maxMembers: maxMembers,
         isPublic: isPublic,
         startedAt: startedAt,
         endedAt: endedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Expedition]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Expedition copyWith({
    Object? id = _Undefined,
    String? roomCode,
    String? title,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedExpedition$heritageSite(),
    int? hostId,
    _ir2mn8w1.UserProfile? host = const _UndefinedExpedition$host(),
    _icnn8fl1.ExpeditionStatus? status,
    int? maxMembers,
    bool? isPublic,
    DateTime? startedAt = const _is.$UndefinedDateTime(),
    DateTime? endedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Expedition(
      id: id is int? ? id : this.id,
      roomCode: roomCode ?? this.roomCode,
      title: title ?? this.title,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      heritageSite: heritageSite is _is.UndefinedSentinel
          ? this.heritageSite?.copyWith()
          : heritageSite,
      hostId: hostId ?? this.hostId,
      host: host is _is.UndefinedSentinel ? this.host?.copyWith() : host,
      status: status ?? this.status,
      maxMembers: maxMembers ?? this.maxMembers,
      isPublic: isPublic ?? this.isPublic,
      startedAt: startedAt is _is.UndefinedSentinel
          ? this.startedAt
          : startedAt,
      endedAt: endedAt is _is.UndefinedSentinel ? this.endedAt : endedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ExpeditionUpdateTable extends _is.UpdateTable<ExpeditionTable> {
  ExpeditionUpdateTable(super.table);

  _is.ColumnValue<String, String> roomCode(String value) => _is.ColumnValue(
    table.roomCode,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<int, int> heritageSiteId(int value) => _is.ColumnValue(
    table.heritageSiteId,
    value,
  );

  _is.ColumnValue<int, int> hostId(int value) => _is.ColumnValue(
    table.hostId,
    value,
  );

  _is.ColumnValue<_icnn8fl1.ExpeditionStatus, _icnn8fl1.ExpeditionStatus>
  status(_icnn8fl1.ExpeditionStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> maxMembers(int value) => _is.ColumnValue(
    table.maxMembers,
    value,
  );

  _is.ColumnValue<bool, bool> isPublic(bool value) => _is.ColumnValue(
    table.isPublic,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime? value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> endedAt(DateTime? value) =>
      _is.ColumnValue(
        table.endedAt,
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

class ExpeditionTable extends _is.Table<int?> {
  ExpeditionTable({super.tableRelation}) : super(tableName: 'expeditions') {
    updateTable = ExpeditionUpdateTable(this);
    roomCode = _is.ColumnString(
      'roomCode',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    heritageSiteId = _is.ColumnInt(
      'heritageSiteId',
      this,
    );
    hostId = _is.ColumnInt(
      'hostId',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    maxMembers = _is.ColumnInt(
      'maxMembers',
      this,
      hasDefault: true,
    );
    isPublic = _is.ColumnBool(
      'isPublic',
      this,
      hasDefault: true,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
    );
    endedAt = _is.ColumnDateTime(
      'endedAt',
      this,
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

  late final ExpeditionUpdateTable updateTable;

  /// Unique room code used by players to join the expedition.
  late final _is.ColumnString roomCode;

  /// Display title for the expedition.
  late final _is.ColumnString title;

  late final _is.ColumnInt heritageSiteId;

  /// Target heritage site for this expedition.
  _imovpp2i.HeritageSiteTable? _heritageSite;

  late final _is.ColumnInt hostId;

  /// UserProfile who hosts and manages this expedition.
  _ir2mn8w1.UserProfileTable? _host;

  /// Current lifecycle status of the expedition.
  late final _is.ColumnEnum<_icnn8fl1.ExpeditionStatus> status;

  /// Maximum number of concurrent members allowed.
  late final _is.ColumnInt maxMembers;

  /// Whether the expedition is discoverable in public lobbies.
  late final _is.ColumnBool isPublic;

  /// Timestamp when the expedition transitioned to active.
  late final _is.ColumnDateTime startedAt;

  /// Timestamp when the expedition ended.
  late final _is.ColumnDateTime endedAt;

  /// Creation timestamp.
  late final _is.ColumnDateTime createdAt;

  /// Last update timestamp.
  late final _is.ColumnDateTime updatedAt;

  _imovpp2i.HeritageSiteTable get heritageSite {
    if (_heritageSite != null) return _heritageSite!;
    _heritageSite = _is.createRelationTable(
      relationFieldName: 'heritageSite',
      field: Expedition.t.heritageSiteId,
      foreignField: _imovpp2i.HeritageSite.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _imovpp2i.HeritageSiteTable(tableRelation: foreignTableRelation),
    );
    return _heritageSite!;
  }

  _ir2mn8w1.UserProfileTable get host {
    if (_host != null) return _host!;
    _host = _is.createRelationTable(
      relationFieldName: 'host',
      field: Expedition.t.hostId,
      foreignField: _ir2mn8w1.UserProfile.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ir2mn8w1.UserProfileTable(tableRelation: foreignTableRelation),
    );
    return _host!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    roomCode,
    title,
    heritageSiteId,
    hostId,
    status,
    maxMembers,
    isPublic,
    startedAt,
    endedAt,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'heritageSite') {
      return heritageSite;
    }
    if (relationField == 'host') {
      return host;
    }
    return null;
  }
}

class ExpeditionInclude extends _is.IncludeObject {
  ExpeditionInclude._({
    _imovpp2i.HeritageSiteInclude? heritageSite,
    _ir2mn8w1.UserProfileInclude? host,
  }) {
    _heritageSite = heritageSite;
    _host = host;
  }

  _imovpp2i.HeritageSiteInclude? _heritageSite;

  _ir2mn8w1.UserProfileInclude? _host;

  @override
  Map<String, _is.Include?> get includes => {
    'heritageSite': _heritageSite,
    'host': _host,
  };

  @override
  _is.Table<int?> get table => Expedition.t;
}

class ExpeditionIncludeList extends _is.IncludeList {
  ExpeditionIncludeList._({
    _is.WhereExpressionBuilder<ExpeditionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Expedition.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Expedition.t;
}

class ExpeditionRepository {
  const ExpeditionRepository._();

  final attachRow = const ExpeditionAttachRowRepository._();

  /// Returns a list of [Expedition]s matching the given query parameters.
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
  Future<List<Expedition>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionTable>? orderByList,
    _is.Transaction? transaction,
    ExpeditionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Expedition>(
      where: where?.call(Expedition.t),
      orderBy: orderBy?.call(Expedition.t),
      orderByList: orderByList?.call(Expedition.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Expedition]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Expedition.t`.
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
  _ida.Stream<List<Expedition>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionTable>? orderByList,
    ExpeditionInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Expedition>(
      where: where?.call(Expedition.t),
      orderBy: orderBy?.call(Expedition.t),
      orderByList: orderByList?.call(Expedition.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Expedition] matching the given query parameters.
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
  Future<Expedition?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionTable>? where,
    int? offset,
    _is.OrderByBuilder<ExpeditionTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionTable>? orderByList,
    _is.Transaction? transaction,
    ExpeditionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Expedition>(
      where: where?.call(Expedition.t),
      orderBy: orderBy?.call(Expedition.t),
      orderByList: orderByList?.call(Expedition.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Expedition] by its [id] or null if no such row exists.
  Future<Expedition?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ExpeditionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Expedition>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Expedition]s in the list and returns the inserted rows.
  ///
  /// The returned [Expedition]s will have their `id` fields set.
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
  Future<List<Expedition>> insert(
    _is.DatabaseSession session,
    List<Expedition> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Expedition>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Expedition] and returns the inserted row.
  ///
  /// The returned [Expedition] will have its `id` field set.
  Future<Expedition> insertRow(
    _is.DatabaseSession session,
    Expedition row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Expedition>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Expedition]s in the list and returns the resulting rows.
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
  /// The returned [Expedition]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Expedition>> upsert(
    _is.DatabaseSession session,
    List<Expedition> rows, {
    required _is.ColumnSelections<ExpeditionTable> conflictColumns,
    _is.ColumnSelections<ExpeditionTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpeditionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Expedition>(
      rows,
      conflictColumns: conflictColumns(Expedition.t),
      updateColumns: updateColumns?.call(Expedition.t),
      updateWhere: updateWhere?.call(Expedition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Expedition] and returns the resulting row.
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
  /// The returned [Expedition] will have its `id` field set.
  Future<Expedition?> upsertRow(
    _is.DatabaseSession session,
    Expedition row, {
    required _is.ColumnSelections<ExpeditionTable> conflictColumns,
    _is.ColumnSelections<ExpeditionTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpeditionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Expedition>(
      row,
      conflictColumns: conflictColumns(Expedition.t),
      updateColumns: updateColumns?.call(Expedition.t),
      updateWhere: updateWhere?.call(Expedition.t),
      transaction: transaction,
    );
  }

  /// Updates all [Expedition]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Expedition>> update(
    _is.DatabaseSession session,
    List<Expedition> rows, {
    _is.ColumnSelections<ExpeditionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Expedition>(
      rows,
      columns: columns?.call(Expedition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Expedition]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Expedition> updateRow(
    _is.DatabaseSession session,
    Expedition row, {
    _is.ColumnSelections<ExpeditionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Expedition>(
      row,
      columns: columns?.call(Expedition.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Expedition] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Expedition?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ExpeditionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Expedition>(
      id,
      columnValues: columnValues(Expedition.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Expedition]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Expedition>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ExpeditionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ExpeditionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Expedition>(
      columnValues: columnValues(Expedition.t.updateTable),
      where: where(Expedition.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Expedition.t),
      orderByList: orderByList?.call(Expedition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Expedition]s in the list and returns the deleted rows.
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
  Future<List<Expedition>> delete(
    _is.DatabaseSession session,
    List<Expedition> rows, {
    _is.OrderByBuilder<ExpeditionTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Expedition>(
      rows,
      orderBy: orderBy?.call(Expedition.t),
      orderByList: orderByList?.call(Expedition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Expedition].
  Future<Expedition> deleteRow(
    _is.DatabaseSession session,
    Expedition row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Expedition>(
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
  Future<List<Expedition>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpeditionTable> where,
    _is.OrderByBuilder<ExpeditionTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Expedition>(
      where: where(Expedition.t),
      orderBy: orderBy?.call(Expedition.t),
      orderByList: orderByList?.call(Expedition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Expedition>(
      where: where?.call(Expedition.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Expedition] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpeditionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Expedition>(
      where: where(Expedition.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ExpeditionAttachRowRepository {
  const ExpeditionAttachRowRepository._();

  /// Creates a relation between the given [Expedition] and [HeritageSite]
  /// by setting the [Expedition]'s foreign key `heritageSiteId` to refer to the [HeritageSite].
  Future<void> heritageSite(
    _is.DatabaseSession session,
    Expedition expedition,
    _imovpp2i.HeritageSite heritageSite, {
    _is.Transaction? transaction,
  }) async {
    if (expedition.id == null) {
      throw ArgumentError.notNull('expedition.id');
    }
    if (heritageSite.id == null) {
      throw ArgumentError.notNull('heritageSite.id');
    }

    var $expedition = expedition.copyWith(heritageSiteId: heritageSite.id);
    await session.db.updateRow<Expedition>(
      $expedition,
      columns: [Expedition.t.heritageSiteId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Expedition] and [UserProfile]
  /// by setting the [Expedition]'s foreign key `hostId` to refer to the [UserProfile].
  Future<void> host(
    _is.DatabaseSession session,
    Expedition expedition,
    _ir2mn8w1.UserProfile host, {
    _is.Transaction? transaction,
  }) async {
    if (expedition.id == null) {
      throw ArgumentError.notNull('expedition.id');
    }
    if (host.id == null) {
      throw ArgumentError.notNull('host.id');
    }

    var $expedition = expedition.copyWith(hostId: host.id);
    await session.db.updateRow<Expedition>(
      $expedition,
      columns: [Expedition.t.hostId],
      transaction: transaction,
    );
  }
}
