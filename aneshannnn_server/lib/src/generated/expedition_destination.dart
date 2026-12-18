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
import 'heritage_site.dart' as _imovpp2i;

/// Suggested, voted, and host-confirmed heritage destination for an expedition.
abstract class ExpeditionDestination
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ExpeditionDestination._({
    this.id,
    required this.expeditionId,
    this.expedition,
    required this.heritageSiteId,
    this.heritageSite,
    required this.suggestedByProfileId,
    bool? isSelected,
    int? orderIndex,
    String? voterIdsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isSelected = isSelected ?? false,
       orderIndex = orderIndex ?? 0,
       voterIdsJson = voterIdsJson ?? '[]',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ExpeditionDestination({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required int suggestedByProfileId,
    bool? isSelected,
    int? orderIndex,
    String? voterIdsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ExpeditionDestinationImpl;

  factory ExpeditionDestination.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ExpeditionDestination(
      id: jsonSerialization['id'] as int?,
      expeditionId: jsonSerialization['expeditionId'] as int,
      expedition: jsonSerialization['expedition'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ik2td68k.Expedition>(
              jsonSerialization['expedition'],
            ),
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      heritageSite: jsonSerialization['heritageSite'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_imovpp2i.HeritageSite>(
              jsonSerialization['heritageSite'],
            ),
      suggestedByProfileId: jsonSerialization['suggestedByProfileId'] as int,
      isSelected: jsonSerialization['isSelected'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isSelected']),
      orderIndex: jsonSerialization['orderIndex'] as int?,
      voterIdsJson: jsonSerialization['voterIdsJson'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ExpeditionDestinationTable();

  static const db = ExpeditionDestinationRepository._();

  @override
  int? id;

  int expeditionId;

  _ik2td68k.Expedition? expedition;

  int heritageSiteId;

  _imovpp2i.HeritageSite? heritageSite;

  int suggestedByProfileId;

  bool isSelected;

  int orderIndex;

  String voterIdsJson;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ExpeditionDestination]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ExpeditionDestination copyWith({
    int? id,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionDestination$expedition(),
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedExpeditionDestination$heritageSite(),
    int? suggestedByProfileId,
    bool? isSelected,
    int? orderIndex,
    String? voterIdsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionDestination',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJson(),
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null) 'heritageSite': heritageSite?.toJson(),
      'suggestedByProfileId': suggestedByProfileId,
      'isSelected': isSelected,
      'orderIndex': orderIndex,
      'voterIdsJson': voterIdsJson,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionDestination',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJsonForProtocol(),
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null)
        'heritageSite': heritageSite?.toJsonForProtocol(),
      'suggestedByProfileId': suggestedByProfileId,
      'isSelected': isSelected,
      'orderIndex': orderIndex,
      'voterIdsJson': voterIdsJson,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ExpeditionDestinationInclude include({
    _ik2td68k.ExpeditionInclude? expedition,
    _imovpp2i.HeritageSiteInclude? heritageSite,
  }) {
    return ExpeditionDestinationInclude._(
      expedition: expedition,
      heritageSite: heritageSite,
    );
  }

  static ExpeditionDestinationIncludeList includeList({
    _is.WhereExpressionBuilder<ExpeditionDestinationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionDestinationTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionDestinationTable>? orderByList,
    ExpeditionDestinationInclude? include,
  }) {
    return ExpeditionDestinationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExpeditionDestination.t),
      orderByList: orderByList?.call(ExpeditionDestination.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedExpeditionDestination$expedition extends _is.UndefinedSentinel
    implements _ik2td68k.Expedition {
  const _UndefinedExpeditionDestination$expedition();
}

class _UndefinedExpeditionDestination$heritageSite extends _is.UndefinedSentinel
    implements _imovpp2i.HeritageSite {
  const _UndefinedExpeditionDestination$heritageSite();
}

class _ExpeditionDestinationImpl extends ExpeditionDestination {
  _ExpeditionDestinationImpl({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required int suggestedByProfileId,
    bool? isSelected,
    int? orderIndex,
    String? voterIdsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         expeditionId: expeditionId,
         expedition: expedition,
         heritageSiteId: heritageSiteId,
         heritageSite: heritageSite,
         suggestedByProfileId: suggestedByProfileId,
         isSelected: isSelected,
         orderIndex: orderIndex,
         voterIdsJson: voterIdsJson,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ExpeditionDestination]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ExpeditionDestination copyWith({
    Object? id = _Undefined,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionDestination$expedition(),
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedExpeditionDestination$heritageSite(),
    int? suggestedByProfileId,
    bool? isSelected,
    int? orderIndex,
    String? voterIdsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ExpeditionDestination(
      id: id is int? ? id : this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      expedition: expedition is _is.UndefinedSentinel
          ? this.expedition?.copyWith()
          : expedition,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      heritageSite: heritageSite is _is.UndefinedSentinel
          ? this.heritageSite?.copyWith()
          : heritageSite,
      suggestedByProfileId: suggestedByProfileId ?? this.suggestedByProfileId,
      isSelected: isSelected ?? this.isSelected,
      orderIndex: orderIndex ?? this.orderIndex,
      voterIdsJson: voterIdsJson ?? this.voterIdsJson,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ExpeditionDestinationUpdateTable
    extends _is.UpdateTable<ExpeditionDestinationTable> {
  ExpeditionDestinationUpdateTable(super.table);

  _is.ColumnValue<int, int> expeditionId(int value) => _is.ColumnValue(
    table.expeditionId,
    value,
  );

  _is.ColumnValue<int, int> heritageSiteId(int value) => _is.ColumnValue(
    table.heritageSiteId,
    value,
  );

  _is.ColumnValue<int, int> suggestedByProfileId(int value) => _is.ColumnValue(
    table.suggestedByProfileId,
    value,
  );

  _is.ColumnValue<bool, bool> isSelected(bool value) => _is.ColumnValue(
    table.isSelected,
    value,
  );

  _is.ColumnValue<int, int> orderIndex(int value) => _is.ColumnValue(
    table.orderIndex,
    value,
  );

  _is.ColumnValue<String, String> voterIdsJson(String value) => _is.ColumnValue(
    table.voterIdsJson,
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

class ExpeditionDestinationTable extends _is.Table<int?> {
  ExpeditionDestinationTable({super.tableRelation})
    : super(tableName: 'expedition_destinations') {
    updateTable = ExpeditionDestinationUpdateTable(this);
    expeditionId = _is.ColumnInt(
      'expeditionId',
      this,
    );
    heritageSiteId = _is.ColumnInt(
      'heritageSiteId',
      this,
    );
    suggestedByProfileId = _is.ColumnInt(
      'suggestedByProfileId',
      this,
    );
    isSelected = _is.ColumnBool(
      'isSelected',
      this,
      hasDefault: true,
    );
    orderIndex = _is.ColumnInt(
      'orderIndex',
      this,
      hasDefault: true,
    );
    voterIdsJson = _is.ColumnString(
      'voterIdsJson',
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

  late final ExpeditionDestinationUpdateTable updateTable;

  late final _is.ColumnInt expeditionId;

  _ik2td68k.ExpeditionTable? _expedition;

  late final _is.ColumnInt heritageSiteId;

  _imovpp2i.HeritageSiteTable? _heritageSite;

  late final _is.ColumnInt suggestedByProfileId;

  late final _is.ColumnBool isSelected;

  late final _is.ColumnInt orderIndex;

  late final _is.ColumnString voterIdsJson;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  _ik2td68k.ExpeditionTable get expedition {
    if (_expedition != null) return _expedition!;
    _expedition = _is.createRelationTable(
      relationFieldName: 'expedition',
      field: ExpeditionDestination.t.expeditionId,
      foreignField: _ik2td68k.Expedition.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ik2td68k.ExpeditionTable(tableRelation: foreignTableRelation),
    );
    return _expedition!;
  }

  _imovpp2i.HeritageSiteTable get heritageSite {
    if (_heritageSite != null) return _heritageSite!;
    _heritageSite = _is.createRelationTable(
      relationFieldName: 'heritageSite',
      field: ExpeditionDestination.t.heritageSiteId,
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
    expeditionId,
    heritageSiteId,
    suggestedByProfileId,
    isSelected,
    orderIndex,
    voterIdsJson,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'expedition') {
      return expedition;
    }
    if (relationField == 'heritageSite') {
      return heritageSite;
    }
    return null;
  }
}

class ExpeditionDestinationInclude extends _is.IncludeObject {
  ExpeditionDestinationInclude._({
    _ik2td68k.ExpeditionInclude? expedition,
    _imovpp2i.HeritageSiteInclude? heritageSite,
  }) {
    _expedition = expedition;
    _heritageSite = heritageSite;
  }

  _ik2td68k.ExpeditionInclude? _expedition;

  _imovpp2i.HeritageSiteInclude? _heritageSite;

  @override
  Map<String, _is.Include?> get includes => {
    'expedition': _expedition,
    'heritageSite': _heritageSite,
  };

  @override
  _is.Table<int?> get table => ExpeditionDestination.t;
}

class ExpeditionDestinationIncludeList extends _is.IncludeList {
  ExpeditionDestinationIncludeList._({
    _is.WhereExpressionBuilder<ExpeditionDestinationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ExpeditionDestination.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ExpeditionDestination.t;
}

class ExpeditionDestinationRepository {
  const ExpeditionDestinationRepository._();

  final attachRow = const ExpeditionDestinationAttachRowRepository._();

  /// Returns a list of [ExpeditionDestination]s matching the given query parameters.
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
  Future<List<ExpeditionDestination>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionDestinationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionDestinationTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionDestinationTable>? orderByList,
    _is.Transaction? transaction,
    ExpeditionDestinationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ExpeditionDestination>(
      where: where?.call(ExpeditionDestination.t),
      orderBy: orderBy?.call(ExpeditionDestination.t),
      orderByList: orderByList?.call(ExpeditionDestination.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ExpeditionDestination]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ExpeditionDestination.t`.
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
  _ida.Stream<List<ExpeditionDestination>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionDestinationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionDestinationTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionDestinationTable>? orderByList,
    ExpeditionDestinationInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ExpeditionDestination>(
      where: where?.call(ExpeditionDestination.t),
      orderBy: orderBy?.call(ExpeditionDestination.t),
      orderByList: orderByList?.call(ExpeditionDestination.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ExpeditionDestination] matching the given query parameters.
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
  Future<ExpeditionDestination?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionDestinationTable>? where,
    int? offset,
    _is.OrderByBuilder<ExpeditionDestinationTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionDestinationTable>? orderByList,
    _is.Transaction? transaction,
    ExpeditionDestinationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ExpeditionDestination>(
      where: where?.call(ExpeditionDestination.t),
      orderBy: orderBy?.call(ExpeditionDestination.t),
      orderByList: orderByList?.call(ExpeditionDestination.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ExpeditionDestination] by its [id] or null if no such row exists.
  Future<ExpeditionDestination?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ExpeditionDestinationInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ExpeditionDestination>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ExpeditionDestination]s in the list and returns the inserted rows.
  ///
  /// The returned [ExpeditionDestination]s will have their `id` fields set.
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
  Future<List<ExpeditionDestination>> insert(
    _is.DatabaseSession session,
    List<ExpeditionDestination> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ExpeditionDestination>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ExpeditionDestination] and returns the inserted row.
  ///
  /// The returned [ExpeditionDestination] will have its `id` field set.
  Future<ExpeditionDestination> insertRow(
    _is.DatabaseSession session,
    ExpeditionDestination row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ExpeditionDestination>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ExpeditionDestination]s in the list and returns the resulting rows.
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
  /// The returned [ExpeditionDestination]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionDestination>> upsert(
    _is.DatabaseSession session,
    List<ExpeditionDestination> rows, {
    required _is.ColumnSelections<ExpeditionDestinationTable> conflictColumns,
    _is.ColumnSelections<ExpeditionDestinationTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpeditionDestinationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ExpeditionDestination>(
      rows,
      conflictColumns: conflictColumns(ExpeditionDestination.t),
      updateColumns: updateColumns?.call(ExpeditionDestination.t),
      updateWhere: updateWhere?.call(ExpeditionDestination.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ExpeditionDestination] and returns the resulting row.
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
  /// The returned [ExpeditionDestination] will have its `id` field set.
  Future<ExpeditionDestination?> upsertRow(
    _is.DatabaseSession session,
    ExpeditionDestination row, {
    required _is.ColumnSelections<ExpeditionDestinationTable> conflictColumns,
    _is.ColumnSelections<ExpeditionDestinationTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpeditionDestinationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ExpeditionDestination>(
      row,
      conflictColumns: conflictColumns(ExpeditionDestination.t),
      updateColumns: updateColumns?.call(ExpeditionDestination.t),
      updateWhere: updateWhere?.call(ExpeditionDestination.t),
      transaction: transaction,
    );
  }

  /// Updates all [ExpeditionDestination]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionDestination>> update(
    _is.DatabaseSession session,
    List<ExpeditionDestination> rows, {
    _is.ColumnSelections<ExpeditionDestinationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ExpeditionDestination>(
      rows,
      columns: columns?.call(ExpeditionDestination.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ExpeditionDestination]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ExpeditionDestination> updateRow(
    _is.DatabaseSession session,
    ExpeditionDestination row, {
    _is.ColumnSelections<ExpeditionDestinationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ExpeditionDestination>(
      row,
      columns: columns?.call(ExpeditionDestination.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExpeditionDestination] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ExpeditionDestination?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ExpeditionDestinationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ExpeditionDestination>(
      id,
      columnValues: columnValues(ExpeditionDestination.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ExpeditionDestination]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionDestination>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ExpeditionDestinationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ExpeditionDestinationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionDestinationTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionDestinationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ExpeditionDestination>(
      columnValues: columnValues(ExpeditionDestination.t.updateTable),
      where: where(ExpeditionDestination.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExpeditionDestination.t),
      orderByList: orderByList?.call(ExpeditionDestination.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ExpeditionDestination]s in the list and returns the deleted rows.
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
  Future<List<ExpeditionDestination>> delete(
    _is.DatabaseSession session,
    List<ExpeditionDestination> rows, {
    _is.OrderByBuilder<ExpeditionDestinationTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionDestinationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ExpeditionDestination>(
      rows,
      orderBy: orderBy?.call(ExpeditionDestination.t),
      orderByList: orderByList?.call(ExpeditionDestination.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ExpeditionDestination].
  Future<ExpeditionDestination> deleteRow(
    _is.DatabaseSession session,
    ExpeditionDestination row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ExpeditionDestination>(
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
  Future<List<ExpeditionDestination>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpeditionDestinationTable> where,
    _is.OrderByBuilder<ExpeditionDestinationTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionDestinationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ExpeditionDestination>(
      where: where(ExpeditionDestination.t),
      orderBy: orderBy?.call(ExpeditionDestination.t),
      orderByList: orderByList?.call(ExpeditionDestination.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionDestinationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ExpeditionDestination>(
      where: where?.call(ExpeditionDestination.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ExpeditionDestination] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpeditionDestinationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ExpeditionDestination>(
      where: where(ExpeditionDestination.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ExpeditionDestinationAttachRowRepository {
  const ExpeditionDestinationAttachRowRepository._();

  /// Creates a relation between the given [ExpeditionDestination] and [Expedition]
  /// by setting the [ExpeditionDestination]'s foreign key `expeditionId` to refer to the [Expedition].
  Future<void> expedition(
    _is.DatabaseSession session,
    ExpeditionDestination expeditionDestination,
    _ik2td68k.Expedition expedition, {
    _is.Transaction? transaction,
  }) async {
    if (expeditionDestination.id == null) {
      throw ArgumentError.notNull('expeditionDestination.id');
    }
    if (expedition.id == null) {
      throw ArgumentError.notNull('expedition.id');
    }

    var $expeditionDestination = expeditionDestination.copyWith(
      expeditionId: expedition.id,
    );
    await session.db.updateRow<ExpeditionDestination>(
      $expeditionDestination,
      columns: [ExpeditionDestination.t.expeditionId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ExpeditionDestination] and [HeritageSite]
  /// by setting the [ExpeditionDestination]'s foreign key `heritageSiteId` to refer to the [HeritageSite].
  Future<void> heritageSite(
    _is.DatabaseSession session,
    ExpeditionDestination expeditionDestination,
    _imovpp2i.HeritageSite heritageSite, {
    _is.Transaction? transaction,
  }) async {
    if (expeditionDestination.id == null) {
      throw ArgumentError.notNull('expeditionDestination.id');
    }
    if (heritageSite.id == null) {
      throw ArgumentError.notNull('heritageSite.id');
    }

    var $expeditionDestination = expeditionDestination.copyWith(
      heritageSiteId: heritageSite.id,
    );
    await session.db.updateRow<ExpeditionDestination>(
      $expeditionDestination,
      columns: [ExpeditionDestination.t.heritageSiteId],
      transaction: transaction,
    );
  }
}
