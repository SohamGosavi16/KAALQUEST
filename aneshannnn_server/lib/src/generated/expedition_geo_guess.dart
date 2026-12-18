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

/// Player location guess submitted during an expedition's GeoGuessr stage.
abstract class ExpeditionGeoGuess
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ExpeditionGeoGuess._({
    this.id,
    required this.expeditionId,
    this.expedition,
    required this.heritageSiteId,
    required this.userProfileId,
    required this.username,
    required this.guessedLatitude,
    required this.guessedLongitude,
    required this.distanceKm,
    bool? isCorrect,
    required this.pointsAwarded,
    DateTime? submittedAt,
  }) : isCorrect = isCorrect ?? false,
       submittedAt = submittedAt ?? DateTime.now();

  factory ExpeditionGeoGuess({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int heritageSiteId,
    required int userProfileId,
    required String username,
    required double guessedLatitude,
    required double guessedLongitude,
    required double distanceKm,
    bool? isCorrect,
    required int pointsAwarded,
    DateTime? submittedAt,
  }) = _ExpeditionGeoGuessImpl;

  factory ExpeditionGeoGuess.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpeditionGeoGuess(
      id: jsonSerialization['id'] as int?,
      expeditionId: jsonSerialization['expeditionId'] as int,
      expedition: jsonSerialization['expedition'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ik2td68k.Expedition>(
              jsonSerialization['expedition'],
            ),
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      userProfileId: jsonSerialization['userProfileId'] as int,
      username: jsonSerialization['username'] as String,
      guessedLatitude: (jsonSerialization['guessedLatitude'] as num).toDouble(),
      guessedLongitude: (jsonSerialization['guessedLongitude'] as num)
          .toDouble(),
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      isCorrect: jsonSerialization['isCorrect'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isCorrect']),
      pointsAwarded: jsonSerialization['pointsAwarded'] as int,
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
    );
  }

  static final t = ExpeditionGeoGuessTable();

  static const db = ExpeditionGeoGuessRepository._();

  @override
  int? id;

  int expeditionId;

  _ik2td68k.Expedition? expedition;

  int heritageSiteId;

  int userProfileId;

  String username;

  double guessedLatitude;

  double guessedLongitude;

  double distanceKm;

  bool isCorrect;

  int pointsAwarded;

  DateTime submittedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ExpeditionGeoGuess]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ExpeditionGeoGuess copyWith({
    int? id,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionGeoGuess$expedition(),
    int? heritageSiteId,
    int? userProfileId,
    String? username,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceKm,
    bool? isCorrect,
    int? pointsAwarded,
    DateTime? submittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionGeoGuess',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJson(),
      'heritageSiteId': heritageSiteId,
      'userProfileId': userProfileId,
      'username': username,
      'guessedLatitude': guessedLatitude,
      'guessedLongitude': guessedLongitude,
      'distanceKm': distanceKm,
      'isCorrect': isCorrect,
      'pointsAwarded': pointsAwarded,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionGeoGuess',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJsonForProtocol(),
      'heritageSiteId': heritageSiteId,
      'userProfileId': userProfileId,
      'username': username,
      'guessedLatitude': guessedLatitude,
      'guessedLongitude': guessedLongitude,
      'distanceKm': distanceKm,
      'isCorrect': isCorrect,
      'pointsAwarded': pointsAwarded,
      'submittedAt': submittedAt.toJson(),
    };
  }

  static ExpeditionGeoGuessInclude include({
    _ik2td68k.ExpeditionInclude? expedition,
  }) {
    return ExpeditionGeoGuessInclude._(expedition: expedition);
  }

  static ExpeditionGeoGuessIncludeList includeList({
    _is.WhereExpressionBuilder<ExpeditionGeoGuessTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionGeoGuessTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionGeoGuessTable>? orderByList,
    ExpeditionGeoGuessInclude? include,
  }) {
    return ExpeditionGeoGuessIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExpeditionGeoGuess.t),
      orderByList: orderByList?.call(ExpeditionGeoGuess.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedExpeditionGeoGuess$expedition extends _is.UndefinedSentinel
    implements _ik2td68k.Expedition {
  const _UndefinedExpeditionGeoGuess$expedition();
}

class _ExpeditionGeoGuessImpl extends ExpeditionGeoGuess {
  _ExpeditionGeoGuessImpl({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int heritageSiteId,
    required int userProfileId,
    required String username,
    required double guessedLatitude,
    required double guessedLongitude,
    required double distanceKm,
    bool? isCorrect,
    required int pointsAwarded,
    DateTime? submittedAt,
  }) : super._(
         id: id,
         expeditionId: expeditionId,
         expedition: expedition,
         heritageSiteId: heritageSiteId,
         userProfileId: userProfileId,
         username: username,
         guessedLatitude: guessedLatitude,
         guessedLongitude: guessedLongitude,
         distanceKm: distanceKm,
         isCorrect: isCorrect,
         pointsAwarded: pointsAwarded,
         submittedAt: submittedAt,
       );

  /// Returns a shallow copy of this [ExpeditionGeoGuess]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ExpeditionGeoGuess copyWith({
    Object? id = _Undefined,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionGeoGuess$expedition(),
    int? heritageSiteId,
    int? userProfileId,
    String? username,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceKm,
    bool? isCorrect,
    int? pointsAwarded,
    DateTime? submittedAt,
  }) {
    return ExpeditionGeoGuess(
      id: id is int? ? id : this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      expedition: expedition is _is.UndefinedSentinel
          ? this.expedition?.copyWith()
          : expedition,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      userProfileId: userProfileId ?? this.userProfileId,
      username: username ?? this.username,
      guessedLatitude: guessedLatitude ?? this.guessedLatitude,
      guessedLongitude: guessedLongitude ?? this.guessedLongitude,
      distanceKm: distanceKm ?? this.distanceKm,
      isCorrect: isCorrect ?? this.isCorrect,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}

class ExpeditionGeoGuessUpdateTable
    extends _is.UpdateTable<ExpeditionGeoGuessTable> {
  ExpeditionGeoGuessUpdateTable(super.table);

  _is.ColumnValue<int, int> expeditionId(int value) => _is.ColumnValue(
    table.expeditionId,
    value,
  );

  _is.ColumnValue<int, int> heritageSiteId(int value) => _is.ColumnValue(
    table.heritageSiteId,
    value,
  );

  _is.ColumnValue<int, int> userProfileId(int value) => _is.ColumnValue(
    table.userProfileId,
    value,
  );

  _is.ColumnValue<String, String> username(String value) => _is.ColumnValue(
    table.username,
    value,
  );

  _is.ColumnValue<double, double> guessedLatitude(double value) =>
      _is.ColumnValue(
        table.guessedLatitude,
        value,
      );

  _is.ColumnValue<double, double> guessedLongitude(double value) =>
      _is.ColumnValue(
        table.guessedLongitude,
        value,
      );

  _is.ColumnValue<double, double> distanceKm(double value) => _is.ColumnValue(
    table.distanceKm,
    value,
  );

  _is.ColumnValue<bool, bool> isCorrect(bool value) => _is.ColumnValue(
    table.isCorrect,
    value,
  );

  _is.ColumnValue<int, int> pointsAwarded(int value) => _is.ColumnValue(
    table.pointsAwarded,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime value) =>
      _is.ColumnValue(
        table.submittedAt,
        value,
      );
}

class ExpeditionGeoGuessTable extends _is.Table<int?> {
  ExpeditionGeoGuessTable({super.tableRelation})
    : super(tableName: 'expedition_geo_guesses') {
    updateTable = ExpeditionGeoGuessUpdateTable(this);
    expeditionId = _is.ColumnInt(
      'expeditionId',
      this,
    );
    heritageSiteId = _is.ColumnInt(
      'heritageSiteId',
      this,
    );
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    username = _is.ColumnString(
      'username',
      this,
    );
    guessedLatitude = _is.ColumnDouble(
      'guessedLatitude',
      this,
    );
    guessedLongitude = _is.ColumnDouble(
      'guessedLongitude',
      this,
    );
    distanceKm = _is.ColumnDouble(
      'distanceKm',
      this,
    );
    isCorrect = _is.ColumnBool(
      'isCorrect',
      this,
      hasDefault: true,
    );
    pointsAwarded = _is.ColumnInt(
      'pointsAwarded',
      this,
    );
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
      this,
      hasDefault: true,
    );
  }

  late final ExpeditionGeoGuessUpdateTable updateTable;

  late final _is.ColumnInt expeditionId;

  _ik2td68k.ExpeditionTable? _expedition;

  late final _is.ColumnInt heritageSiteId;

  late final _is.ColumnInt userProfileId;

  late final _is.ColumnString username;

  late final _is.ColumnDouble guessedLatitude;

  late final _is.ColumnDouble guessedLongitude;

  late final _is.ColumnDouble distanceKm;

  late final _is.ColumnBool isCorrect;

  late final _is.ColumnInt pointsAwarded;

  late final _is.ColumnDateTime submittedAt;

  _ik2td68k.ExpeditionTable get expedition {
    if (_expedition != null) return _expedition!;
    _expedition = _is.createRelationTable(
      relationFieldName: 'expedition',
      field: ExpeditionGeoGuess.t.expeditionId,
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
    heritageSiteId,
    userProfileId,
    username,
    guessedLatitude,
    guessedLongitude,
    distanceKm,
    isCorrect,
    pointsAwarded,
    submittedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'expedition') {
      return expedition;
    }
    return null;
  }
}

class ExpeditionGeoGuessInclude extends _is.IncludeObject {
  ExpeditionGeoGuessInclude._({_ik2td68k.ExpeditionInclude? expedition}) {
    _expedition = expedition;
  }

  _ik2td68k.ExpeditionInclude? _expedition;

  @override
  Map<String, _is.Include?> get includes => {'expedition': _expedition};

  @override
  _is.Table<int?> get table => ExpeditionGeoGuess.t;
}

class ExpeditionGeoGuessIncludeList extends _is.IncludeList {
  ExpeditionGeoGuessIncludeList._({
    _is.WhereExpressionBuilder<ExpeditionGeoGuessTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ExpeditionGeoGuess.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ExpeditionGeoGuess.t;
}

class ExpeditionGeoGuessRepository {
  const ExpeditionGeoGuessRepository._();

  final attachRow = const ExpeditionGeoGuessAttachRowRepository._();

  /// Returns a list of [ExpeditionGeoGuess]s matching the given query parameters.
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
  Future<List<ExpeditionGeoGuess>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionGeoGuessTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionGeoGuessTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionGeoGuessTable>? orderByList,
    _is.Transaction? transaction,
    ExpeditionGeoGuessInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ExpeditionGeoGuess>(
      where: where?.call(ExpeditionGeoGuess.t),
      orderBy: orderBy?.call(ExpeditionGeoGuess.t),
      orderByList: orderByList?.call(ExpeditionGeoGuess.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ExpeditionGeoGuess]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ExpeditionGeoGuess.t`.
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
  _ida.Stream<List<ExpeditionGeoGuess>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionGeoGuessTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionGeoGuessTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionGeoGuessTable>? orderByList,
    ExpeditionGeoGuessInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ExpeditionGeoGuess>(
      where: where?.call(ExpeditionGeoGuess.t),
      orderBy: orderBy?.call(ExpeditionGeoGuess.t),
      orderByList: orderByList?.call(ExpeditionGeoGuess.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ExpeditionGeoGuess] matching the given query parameters.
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
  Future<ExpeditionGeoGuess?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionGeoGuessTable>? where,
    int? offset,
    _is.OrderByBuilder<ExpeditionGeoGuessTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionGeoGuessTable>? orderByList,
    _is.Transaction? transaction,
    ExpeditionGeoGuessInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ExpeditionGeoGuess>(
      where: where?.call(ExpeditionGeoGuess.t),
      orderBy: orderBy?.call(ExpeditionGeoGuess.t),
      orderByList: orderByList?.call(ExpeditionGeoGuess.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ExpeditionGeoGuess] by its [id] or null if no such row exists.
  Future<ExpeditionGeoGuess?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ExpeditionGeoGuessInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ExpeditionGeoGuess>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ExpeditionGeoGuess]s in the list and returns the inserted rows.
  ///
  /// The returned [ExpeditionGeoGuess]s will have their `id` fields set.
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
  Future<List<ExpeditionGeoGuess>> insert(
    _is.DatabaseSession session,
    List<ExpeditionGeoGuess> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ExpeditionGeoGuess>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ExpeditionGeoGuess] and returns the inserted row.
  ///
  /// The returned [ExpeditionGeoGuess] will have its `id` field set.
  Future<ExpeditionGeoGuess> insertRow(
    _is.DatabaseSession session,
    ExpeditionGeoGuess row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ExpeditionGeoGuess>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ExpeditionGeoGuess]s in the list and returns the resulting rows.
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
  /// The returned [ExpeditionGeoGuess]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionGeoGuess>> upsert(
    _is.DatabaseSession session,
    List<ExpeditionGeoGuess> rows, {
    required _is.ColumnSelections<ExpeditionGeoGuessTable> conflictColumns,
    _is.ColumnSelections<ExpeditionGeoGuessTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpeditionGeoGuessTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ExpeditionGeoGuess>(
      rows,
      conflictColumns: conflictColumns(ExpeditionGeoGuess.t),
      updateColumns: updateColumns?.call(ExpeditionGeoGuess.t),
      updateWhere: updateWhere?.call(ExpeditionGeoGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ExpeditionGeoGuess] and returns the resulting row.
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
  /// The returned [ExpeditionGeoGuess] will have its `id` field set.
  Future<ExpeditionGeoGuess?> upsertRow(
    _is.DatabaseSession session,
    ExpeditionGeoGuess row, {
    required _is.ColumnSelections<ExpeditionGeoGuessTable> conflictColumns,
    _is.ColumnSelections<ExpeditionGeoGuessTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpeditionGeoGuessTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ExpeditionGeoGuess>(
      row,
      conflictColumns: conflictColumns(ExpeditionGeoGuess.t),
      updateColumns: updateColumns?.call(ExpeditionGeoGuess.t),
      updateWhere: updateWhere?.call(ExpeditionGeoGuess.t),
      transaction: transaction,
    );
  }

  /// Updates all [ExpeditionGeoGuess]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionGeoGuess>> update(
    _is.DatabaseSession session,
    List<ExpeditionGeoGuess> rows, {
    _is.ColumnSelections<ExpeditionGeoGuessTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ExpeditionGeoGuess>(
      rows,
      columns: columns?.call(ExpeditionGeoGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ExpeditionGeoGuess]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ExpeditionGeoGuess> updateRow(
    _is.DatabaseSession session,
    ExpeditionGeoGuess row, {
    _is.ColumnSelections<ExpeditionGeoGuessTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ExpeditionGeoGuess>(
      row,
      columns: columns?.call(ExpeditionGeoGuess.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExpeditionGeoGuess] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ExpeditionGeoGuess?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ExpeditionGeoGuessUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ExpeditionGeoGuess>(
      id,
      columnValues: columnValues(ExpeditionGeoGuess.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ExpeditionGeoGuess]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionGeoGuess>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ExpeditionGeoGuessUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ExpeditionGeoGuessTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionGeoGuessTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionGeoGuessTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ExpeditionGeoGuess>(
      columnValues: columnValues(ExpeditionGeoGuess.t.updateTable),
      where: where(ExpeditionGeoGuess.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExpeditionGeoGuess.t),
      orderByList: orderByList?.call(ExpeditionGeoGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ExpeditionGeoGuess]s in the list and returns the deleted rows.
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
  Future<List<ExpeditionGeoGuess>> delete(
    _is.DatabaseSession session,
    List<ExpeditionGeoGuess> rows, {
    _is.OrderByBuilder<ExpeditionGeoGuessTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionGeoGuessTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ExpeditionGeoGuess>(
      rows,
      orderBy: orderBy?.call(ExpeditionGeoGuess.t),
      orderByList: orderByList?.call(ExpeditionGeoGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ExpeditionGeoGuess].
  Future<ExpeditionGeoGuess> deleteRow(
    _is.DatabaseSession session,
    ExpeditionGeoGuess row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ExpeditionGeoGuess>(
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
  Future<List<ExpeditionGeoGuess>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpeditionGeoGuessTable> where,
    _is.OrderByBuilder<ExpeditionGeoGuessTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionGeoGuessTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ExpeditionGeoGuess>(
      where: where(ExpeditionGeoGuess.t),
      orderBy: orderBy?.call(ExpeditionGeoGuess.t),
      orderByList: orderByList?.call(ExpeditionGeoGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionGeoGuessTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ExpeditionGeoGuess>(
      where: where?.call(ExpeditionGeoGuess.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ExpeditionGeoGuess] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpeditionGeoGuessTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ExpeditionGeoGuess>(
      where: where(ExpeditionGeoGuess.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ExpeditionGeoGuessAttachRowRepository {
  const ExpeditionGeoGuessAttachRowRepository._();

  /// Creates a relation between the given [ExpeditionGeoGuess] and [Expedition]
  /// by setting the [ExpeditionGeoGuess]'s foreign key `expeditionId` to refer to the [Expedition].
  Future<void> expedition(
    _is.DatabaseSession session,
    ExpeditionGeoGuess expeditionGeoGuess,
    _ik2td68k.Expedition expedition, {
    _is.Transaction? transaction,
  }) async {
    if (expeditionGeoGuess.id == null) {
      throw ArgumentError.notNull('expeditionGeoGuess.id');
    }
    if (expedition.id == null) {
      throw ArgumentError.notNull('expedition.id');
    }

    var $expeditionGeoGuess = expeditionGeoGuess.copyWith(
      expeditionId: expedition.id,
    );
    await session.db.updateRow<ExpeditionGeoGuess>(
      $expeditionGeoGuess,
      columns: [ExpeditionGeoGuess.t.expeditionId],
      transaction: transaction,
    );
  }
}
