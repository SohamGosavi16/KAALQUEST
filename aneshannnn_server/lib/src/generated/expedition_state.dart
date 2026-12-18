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
import 'expedition.dart' as _ik2td68k;
import 'expedition_stage.dart' as _i3354q3s;

/// Server-authoritative shared gameplay state for an expedition.
abstract class ExpeditionState
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ExpeditionState._({
    this.id,
    required this.expeditionId,
    this.expedition,
    _i3354q3s.ExpeditionStage? stage,
    int? currentDestinationIndex,
    this.currentHeritageSiteId,
    this.currentChallengeId,
    int? currentChallengeIndex,
    DateTime? stageStartedAt,
    this.stageDataJson,
    DateTime? updatedAt,
  }) : stage = stage ?? _i3354q3s.ExpeditionStage.lobby,
       currentDestinationIndex = currentDestinationIndex ?? 0,
       currentChallengeIndex = currentChallengeIndex ?? 0,
       stageStartedAt = stageStartedAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ExpeditionState({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    _i3354q3s.ExpeditionStage? stage,
    int? currentDestinationIndex,
    int? currentHeritageSiteId,
    int? currentChallengeId,
    int? currentChallengeIndex,
    DateTime? stageStartedAt,
    String? stageDataJson,
    DateTime? updatedAt,
  }) = _ExpeditionStateImpl;

  factory ExpeditionState.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpeditionState(
      id: jsonSerialization['id'] as int?,
      expeditionId: jsonSerialization['expeditionId'] as int,
      expedition: jsonSerialization['expedition'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ik2td68k.Expedition>(
              jsonSerialization['expedition'],
            ),
      stage: jsonSerialization['stage'] == null
          ? null
          : _i3354q3s.ExpeditionStage.fromJson(
              (jsonSerialization['stage'] as String),
            ),
      currentDestinationIndex:
          jsonSerialization['currentDestinationIndex'] as int?,
      currentHeritageSiteId: jsonSerialization['currentHeritageSiteId'] as int?,
      currentChallengeId: jsonSerialization['currentChallengeId'] as int?,
      currentChallengeIndex: jsonSerialization['currentChallengeIndex'] as int?,
      stageStartedAt: jsonSerialization['stageStartedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['stageStartedAt'],
            ),
      stageDataJson: jsonSerialization['stageDataJson'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ExpeditionStateTable();

  static const db = ExpeditionStateRepository._();

  @override
  int? id;

  int expeditionId;

  _ik2td68k.Expedition? expedition;

  _i3354q3s.ExpeditionStage stage;

  int currentDestinationIndex;

  int? currentHeritageSiteId;

  int? currentChallengeId;

  int currentChallengeIndex;

  DateTime stageStartedAt;

  String? stageDataJson;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ExpeditionState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ExpeditionState copyWith({
    int? id,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionState$expedition(),
    _i3354q3s.ExpeditionStage? stage,
    int? currentDestinationIndex,
    int? currentHeritageSiteId,
    int? currentChallengeId,
    int? currentChallengeIndex,
    DateTime? stageStartedAt,
    String? stageDataJson,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionState',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJson(),
      'stage': stage.toJson(),
      'currentDestinationIndex': currentDestinationIndex,
      if (currentHeritageSiteId != null)
        'currentHeritageSiteId': currentHeritageSiteId,
      if (currentChallengeId != null) 'currentChallengeId': currentChallengeId,
      'currentChallengeIndex': currentChallengeIndex,
      'stageStartedAt': stageStartedAt.toJson(),
      if (stageDataJson != null) 'stageDataJson': stageDataJson,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionState',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJsonForProtocol(),
      'stage': stage.toJson(),
      'currentDestinationIndex': currentDestinationIndex,
      if (currentHeritageSiteId != null)
        'currentHeritageSiteId': currentHeritageSiteId,
      if (currentChallengeId != null) 'currentChallengeId': currentChallengeId,
      'currentChallengeIndex': currentChallengeIndex,
      'stageStartedAt': stageStartedAt.toJson(),
      if (stageDataJson != null) 'stageDataJson': stageDataJson,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ExpeditionStateInclude include({
    _ik2td68k.ExpeditionInclude? expedition,
  }) {
    return ExpeditionStateInclude._(expedition: expedition);
  }

  static ExpeditionStateIncludeList includeList({
    _is.WhereExpressionBuilder<ExpeditionStateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionStateTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionStateTable>? orderByList,
    ExpeditionStateInclude? include,
  }) {
    return ExpeditionStateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExpeditionState.t),
      orderByList: orderByList?.call(ExpeditionState.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedExpeditionState$expedition extends _is.UndefinedSentinel
    implements _ik2td68k.Expedition {
  const _UndefinedExpeditionState$expedition();
}

class _ExpeditionStateImpl extends ExpeditionState {
  _ExpeditionStateImpl({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    _i3354q3s.ExpeditionStage? stage,
    int? currentDestinationIndex,
    int? currentHeritageSiteId,
    int? currentChallengeId,
    int? currentChallengeIndex,
    DateTime? stageStartedAt,
    String? stageDataJson,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         expeditionId: expeditionId,
         expedition: expedition,
         stage: stage,
         currentDestinationIndex: currentDestinationIndex,
         currentHeritageSiteId: currentHeritageSiteId,
         currentChallengeId: currentChallengeId,
         currentChallengeIndex: currentChallengeIndex,
         stageStartedAt: stageStartedAt,
         stageDataJson: stageDataJson,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ExpeditionState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ExpeditionState copyWith({
    Object? id = _Undefined,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionState$expedition(),
    _i3354q3s.ExpeditionStage? stage,
    int? currentDestinationIndex,
    Object? currentHeritageSiteId = _Undefined,
    Object? currentChallengeId = _Undefined,
    int? currentChallengeIndex,
    DateTime? stageStartedAt,
    Object? stageDataJson = _Undefined,
    DateTime? updatedAt,
  }) {
    return ExpeditionState(
      id: id is int? ? id : this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      expedition: expedition is _is.UndefinedSentinel
          ? this.expedition?.copyWith()
          : expedition,
      stage: stage ?? this.stage,
      currentDestinationIndex:
          currentDestinationIndex ?? this.currentDestinationIndex,
      currentHeritageSiteId: currentHeritageSiteId is int?
          ? currentHeritageSiteId
          : this.currentHeritageSiteId,
      currentChallengeId: currentChallengeId is int?
          ? currentChallengeId
          : this.currentChallengeId,
      currentChallengeIndex:
          currentChallengeIndex ?? this.currentChallengeIndex,
      stageStartedAt: stageStartedAt ?? this.stageStartedAt,
      stageDataJson: stageDataJson is String?
          ? stageDataJson
          : this.stageDataJson,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ExpeditionStateUpdateTable extends _is.UpdateTable<ExpeditionStateTable> {
  ExpeditionStateUpdateTable(super.table);

  _is.ColumnValue<int, int> expeditionId(int value) => _is.ColumnValue(
    table.expeditionId,
    value,
  );

  _is.ColumnValue<_i3354q3s.ExpeditionStage, _i3354q3s.ExpeditionStage> stage(
    _i3354q3s.ExpeditionStage value,
  ) => _is.ColumnValue(
    table.stage,
    value,
  );

  _is.ColumnValue<int, int> currentDestinationIndex(int value) =>
      _is.ColumnValue(
        table.currentDestinationIndex,
        value,
      );

  _is.ColumnValue<int, int> currentHeritageSiteId(int? value) =>
      _is.ColumnValue(
        table.currentHeritageSiteId,
        value,
      );

  _is.ColumnValue<int, int> currentChallengeId(int? value) => _is.ColumnValue(
    table.currentChallengeId,
    value,
  );

  _is.ColumnValue<int, int> currentChallengeIndex(int value) => _is.ColumnValue(
    table.currentChallengeIndex,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> stageStartedAt(DateTime value) =>
      _is.ColumnValue(
        table.stageStartedAt,
        value,
      );

  _is.ColumnValue<String, String> stageDataJson(String? value) =>
      _is.ColumnValue(
        table.stageDataJson,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class ExpeditionStateTable extends _is.Table<int?> {
  ExpeditionStateTable({super.tableRelation})
    : super(tableName: 'expedition_states') {
    updateTable = ExpeditionStateUpdateTable(this);
    expeditionId = _is.ColumnInt(
      'expeditionId',
      this,
    );
    stage = _is.ColumnEnum(
      'stage',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    currentDestinationIndex = _is.ColumnInt(
      'currentDestinationIndex',
      this,
      hasDefault: true,
    );
    currentHeritageSiteId = _is.ColumnInt(
      'currentHeritageSiteId',
      this,
    );
    currentChallengeId = _is.ColumnInt(
      'currentChallengeId',
      this,
    );
    currentChallengeIndex = _is.ColumnInt(
      'currentChallengeIndex',
      this,
      hasDefault: true,
    );
    stageStartedAt = _is.ColumnDateTime(
      'stageStartedAt',
      this,
      hasDefault: true,
    );
    stageDataJson = _is.ColumnString(
      'stageDataJson',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final ExpeditionStateUpdateTable updateTable;

  late final _is.ColumnInt expeditionId;

  _ik2td68k.ExpeditionTable? _expedition;

  late final _is.ColumnEnum<_i3354q3s.ExpeditionStage> stage;

  late final _is.ColumnInt currentDestinationIndex;

  late final _is.ColumnInt currentHeritageSiteId;

  late final _is.ColumnInt currentChallengeId;

  late final _is.ColumnInt currentChallengeIndex;

  late final _is.ColumnDateTime stageStartedAt;

  late final _is.ColumnString stageDataJson;

  late final _is.ColumnDateTime updatedAt;

  _ik2td68k.ExpeditionTable get expedition {
    if (_expedition != null) return _expedition!;
    _expedition = _is.createRelationTable(
      relationFieldName: 'expedition',
      field: ExpeditionState.t.expeditionId,
      foreignField: _ik2td68k.Expedition.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ik2td68k.ExpeditionTable(tableRelation: foreignTableRelation),
    );
    return _expedition!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    expeditionId,
    stage,
    currentDestinationIndex,
    currentHeritageSiteId,
    currentChallengeId,
    currentChallengeIndex,
    stageStartedAt,
    stageDataJson,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'expedition') {
      return expedition;
    }
    return null;
  }
}

class ExpeditionStateInclude extends _is.IncludeObject {
  ExpeditionStateInclude._({_ik2td68k.ExpeditionInclude? expedition}) {
    _expedition = expedition;
  }

  _ik2td68k.ExpeditionInclude? _expedition;

  @override
  Map<String, _is.Include?> get includes => {'expedition': _expedition};

  @override
  _is.Table<int?> get table => ExpeditionState.t;
}

class ExpeditionStateIncludeList extends _is.IncludeList {
  ExpeditionStateIncludeList._({
    _is.WhereExpressionBuilder<ExpeditionStateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ExpeditionState.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ExpeditionState.t;
}

class ExpeditionStateRepository {
  const ExpeditionStateRepository._();

  final attachRow = const ExpeditionStateAttachRowRepository._();

  /// Returns a list of [ExpeditionState]s matching the given query parameters.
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
  Future<List<ExpeditionState>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionStateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionStateTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionStateTable>? orderByList,
    _is.Transaction? transaction,
    ExpeditionStateInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ExpeditionState>(
      where: where?.call(ExpeditionState.t),
      orderBy: orderBy?.call(ExpeditionState.t),
      orderByList: orderByList?.call(ExpeditionState.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ExpeditionState]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ExpeditionState.t`.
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
  _ida.Stream<List<ExpeditionState>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionStateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionStateTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionStateTable>? orderByList,
    ExpeditionStateInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ExpeditionState>(
      where: where?.call(ExpeditionState.t),
      orderBy: orderBy?.call(ExpeditionState.t),
      orderByList: orderByList?.call(ExpeditionState.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ExpeditionState] matching the given query parameters.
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
  Future<ExpeditionState?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionStateTable>? where,
    int? offset,
    _is.OrderByBuilder<ExpeditionStateTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionStateTable>? orderByList,
    _is.Transaction? transaction,
    ExpeditionStateInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ExpeditionState>(
      where: where?.call(ExpeditionState.t),
      orderBy: orderBy?.call(ExpeditionState.t),
      orderByList: orderByList?.call(ExpeditionState.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ExpeditionState] by its [id] or null if no such row exists.
  Future<ExpeditionState?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ExpeditionStateInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ExpeditionState>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ExpeditionState]s in the list and returns the inserted rows.
  ///
  /// The returned [ExpeditionState]s will have their `id` fields set.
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
  Future<List<ExpeditionState>> insert(
    _is.DatabaseSession session,
    List<ExpeditionState> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ExpeditionState>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ExpeditionState] and returns the inserted row.
  ///
  /// The returned [ExpeditionState] will have its `id` field set.
  Future<ExpeditionState> insertRow(
    _is.DatabaseSession session,
    ExpeditionState row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ExpeditionState>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ExpeditionState]s in the list and returns the resulting rows.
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
  /// The returned [ExpeditionState]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionState>> upsert(
    _is.DatabaseSession session,
    List<ExpeditionState> rows, {
    required _is.ColumnSelections<ExpeditionStateTable> conflictColumns,
    _is.ColumnSelections<ExpeditionStateTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpeditionStateTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ExpeditionState>(
      rows,
      conflictColumns: conflictColumns(ExpeditionState.t),
      updateColumns: updateColumns?.call(ExpeditionState.t),
      updateWhere: updateWhere?.call(ExpeditionState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ExpeditionState] and returns the resulting row.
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
  /// The returned [ExpeditionState] will have its `id` field set.
  Future<ExpeditionState?> upsertRow(
    _is.DatabaseSession session,
    ExpeditionState row, {
    required _is.ColumnSelections<ExpeditionStateTable> conflictColumns,
    _is.ColumnSelections<ExpeditionStateTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpeditionStateTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ExpeditionState>(
      row,
      conflictColumns: conflictColumns(ExpeditionState.t),
      updateColumns: updateColumns?.call(ExpeditionState.t),
      updateWhere: updateWhere?.call(ExpeditionState.t),
      transaction: transaction,
    );
  }

  /// Updates all [ExpeditionState]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionState>> update(
    _is.DatabaseSession session,
    List<ExpeditionState> rows, {
    _is.ColumnSelections<ExpeditionStateTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ExpeditionState>(
      rows,
      columns: columns?.call(ExpeditionState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ExpeditionState]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ExpeditionState> updateRow(
    _is.DatabaseSession session,
    ExpeditionState row, {
    _is.ColumnSelections<ExpeditionStateTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ExpeditionState>(
      row,
      columns: columns?.call(ExpeditionState.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExpeditionState] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ExpeditionState?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ExpeditionStateUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ExpeditionState>(
      id,
      columnValues: columnValues(ExpeditionState.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ExpeditionState]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionState>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ExpeditionStateUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ExpeditionStateTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionStateTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionStateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ExpeditionState>(
      columnValues: columnValues(ExpeditionState.t.updateTable),
      where: where(ExpeditionState.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExpeditionState.t),
      orderByList: orderByList?.call(ExpeditionState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ExpeditionState]s in the list and returns the deleted rows.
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
  Future<List<ExpeditionState>> delete(
    _is.DatabaseSession session,
    List<ExpeditionState> rows, {
    _is.OrderByBuilder<ExpeditionStateTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionStateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ExpeditionState>(
      rows,
      orderBy: orderBy?.call(ExpeditionState.t),
      orderByList: orderByList?.call(ExpeditionState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ExpeditionState].
  Future<ExpeditionState> deleteRow(
    _is.DatabaseSession session,
    ExpeditionState row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ExpeditionState>(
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
  Future<List<ExpeditionState>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpeditionStateTable> where,
    _is.OrderByBuilder<ExpeditionStateTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionStateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ExpeditionState>(
      where: where(ExpeditionState.t),
      orderBy: orderBy?.call(ExpeditionState.t),
      orderByList: orderByList?.call(ExpeditionState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionStateTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ExpeditionState>(
      where: where?.call(ExpeditionState.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ExpeditionState] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpeditionStateTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ExpeditionState>(
      where: where(ExpeditionState.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ExpeditionStateAttachRowRepository {
  const ExpeditionStateAttachRowRepository._();

  /// Creates a relation between the given [ExpeditionState] and [Expedition]
  /// by setting the [ExpeditionState]'s foreign key `expeditionId` to refer to the [Expedition].
  Future<void> expedition(
    _is.DatabaseSession session,
    ExpeditionState expeditionState,
    _ik2td68k.Expedition expedition, {
    _is.Transaction? transaction,
  }) async {
    if (expeditionState.id == null) {
      throw ArgumentError.notNull('expeditionState.id');
    }
    if (expedition.id == null) {
      throw ArgumentError.notNull('expedition.id');
    }

    var $expeditionState = expeditionState.copyWith(
      expeditionId: expedition.id,
    );
    await session.db.updateRow<ExpeditionState>(
      $expeditionState,
      columns: [ExpeditionState.t.expeditionId],
      transaction: transaction,
    );
  }
}
