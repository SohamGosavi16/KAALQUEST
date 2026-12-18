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
import 'mystery_location.dart' as _i26ldrnz;
import 'street_view_game.dart' as _iuo6a447;

/// A single round within a StreetViewGame.
abstract class StreetViewRound
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StreetViewRound._({
    this.id,
    required this.gameId,
    this.game,
    required this.roundNumber,
    required this.mysteryLocationId,
    this.mysteryLocation,
    required this.optionSiteIdsJson,
    required this.optionNamesJson,
    DateTime? startedAt,
    required this.expiresAt,
    bool? isLocked,
  }) : startedAt = startedAt ?? DateTime.now(),
       isLocked = isLocked ?? false;

  factory StreetViewRound({
    int? id,
    required int gameId,
    _iuo6a447.StreetViewGame? game,
    required int roundNumber,
    required int mysteryLocationId,
    _i26ldrnz.MysteryLocation? mysteryLocation,
    required String optionSiteIdsJson,
    required String optionNamesJson,
    DateTime? startedAt,
    required DateTime expiresAt,
    bool? isLocked,
  }) = _StreetViewRoundImpl;

  factory StreetViewRound.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreetViewRound(
      id: jsonSerialization['id'] as int?,
      gameId: jsonSerialization['gameId'] as int,
      game: jsonSerialization['game'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_iuo6a447.StreetViewGame>(
              jsonSerialization['game'],
            ),
      roundNumber: jsonSerialization['roundNumber'] as int,
      mysteryLocationId: jsonSerialization['mysteryLocationId'] as int,
      mysteryLocation: jsonSerialization['mysteryLocation'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_i26ldrnz.MysteryLocation>(
              jsonSerialization['mysteryLocation'],
            ),
      optionSiteIdsJson: jsonSerialization['optionSiteIdsJson'] as String,
      optionNamesJson: jsonSerialization['optionNamesJson'] as String,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      isLocked: jsonSerialization['isLocked'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isLocked']),
    );
  }

  static final t = StreetViewRoundTable();

  static const db = StreetViewRoundRepository._();

  @override
  int? id;

  int gameId;

  _iuo6a447.StreetViewGame? game;

  int roundNumber;

  int mysteryLocationId;

  _i26ldrnz.MysteryLocation? mysteryLocation;

  String optionSiteIdsJson;

  String optionNamesJson;

  DateTime startedAt;

  DateTime expiresAt;

  bool isLocked;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StreetViewRound]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StreetViewRound copyWith({
    int? id,
    int? gameId,
    _iuo6a447.StreetViewGame? game = const _UndefinedStreetViewRound$game(),
    int? roundNumber,
    int? mysteryLocationId,
    _i26ldrnz.MysteryLocation? mysteryLocation =
        const _UndefinedStreetViewRound$mysteryLocation(),
    String? optionSiteIdsJson,
    String? optionNamesJson,
    DateTime? startedAt,
    DateTime? expiresAt,
    bool? isLocked,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreetViewRound',
      if (id != null) 'id': id,
      'gameId': gameId,
      if (game != null) 'game': game?.toJson(),
      'roundNumber': roundNumber,
      'mysteryLocationId': mysteryLocationId,
      if (mysteryLocation != null) 'mysteryLocation': mysteryLocation?.toJson(),
      'optionSiteIdsJson': optionSiteIdsJson,
      'optionNamesJson': optionNamesJson,
      'startedAt': startedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'isLocked': isLocked,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreetViewRound',
      if (id != null) 'id': id,
      'gameId': gameId,
      if (game != null) 'game': game?.toJsonForProtocol(),
      'roundNumber': roundNumber,
      'mysteryLocationId': mysteryLocationId,
      if (mysteryLocation != null)
        'mysteryLocation': mysteryLocation?.toJsonForProtocol(),
      'optionSiteIdsJson': optionSiteIdsJson,
      'optionNamesJson': optionNamesJson,
      'startedAt': startedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'isLocked': isLocked,
    };
  }

  static StreetViewRoundInclude include({
    _iuo6a447.StreetViewGameInclude? game,
    _i26ldrnz.MysteryLocationInclude? mysteryLocation,
  }) {
    return StreetViewRoundInclude._(
      game: game,
      mysteryLocation: mysteryLocation,
    );
  }

  static StreetViewRoundIncludeList includeList({
    _is.WhereExpressionBuilder<StreetViewRoundTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewRoundTable>? orderBy,
    _is.OrderByListBuilder<StreetViewRoundTable>? orderByList,
    StreetViewRoundInclude? include,
  }) {
    return StreetViewRoundIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreetViewRound.t),
      orderByList: orderByList?.call(StreetViewRound.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStreetViewRound$game extends _is.UndefinedSentinel
    implements _iuo6a447.StreetViewGame {
  const _UndefinedStreetViewRound$game();
}

class _UndefinedStreetViewRound$mysteryLocation extends _is.UndefinedSentinel
    implements _i26ldrnz.MysteryLocation {
  const _UndefinedStreetViewRound$mysteryLocation();
}

class _StreetViewRoundImpl extends StreetViewRound {
  _StreetViewRoundImpl({
    int? id,
    required int gameId,
    _iuo6a447.StreetViewGame? game,
    required int roundNumber,
    required int mysteryLocationId,
    _i26ldrnz.MysteryLocation? mysteryLocation,
    required String optionSiteIdsJson,
    required String optionNamesJson,
    DateTime? startedAt,
    required DateTime expiresAt,
    bool? isLocked,
  }) : super._(
         id: id,
         gameId: gameId,
         game: game,
         roundNumber: roundNumber,
         mysteryLocationId: mysteryLocationId,
         mysteryLocation: mysteryLocation,
         optionSiteIdsJson: optionSiteIdsJson,
         optionNamesJson: optionNamesJson,
         startedAt: startedAt,
         expiresAt: expiresAt,
         isLocked: isLocked,
       );

  /// Returns a shallow copy of this [StreetViewRound]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StreetViewRound copyWith({
    Object? id = _Undefined,
    int? gameId,
    _iuo6a447.StreetViewGame? game = const _UndefinedStreetViewRound$game(),
    int? roundNumber,
    int? mysteryLocationId,
    _i26ldrnz.MysteryLocation? mysteryLocation =
        const _UndefinedStreetViewRound$mysteryLocation(),
    String? optionSiteIdsJson,
    String? optionNamesJson,
    DateTime? startedAt,
    DateTime? expiresAt,
    bool? isLocked,
  }) {
    return StreetViewRound(
      id: id is int? ? id : this.id,
      gameId: gameId ?? this.gameId,
      game: game is _is.UndefinedSentinel ? this.game?.copyWith() : game,
      roundNumber: roundNumber ?? this.roundNumber,
      mysteryLocationId: mysteryLocationId ?? this.mysteryLocationId,
      mysteryLocation: mysteryLocation is _is.UndefinedSentinel
          ? this.mysteryLocation?.copyWith()
          : mysteryLocation,
      optionSiteIdsJson: optionSiteIdsJson ?? this.optionSiteIdsJson,
      optionNamesJson: optionNamesJson ?? this.optionNamesJson,
      startedAt: startedAt ?? this.startedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      isLocked: isLocked ?? this.isLocked,
    );
  }
}

class StreetViewRoundUpdateTable extends _is.UpdateTable<StreetViewRoundTable> {
  StreetViewRoundUpdateTable(super.table);

  _is.ColumnValue<int, int> gameId(int value) => _is.ColumnValue(
    table.gameId,
    value,
  );

  _is.ColumnValue<int, int> roundNumber(int value) => _is.ColumnValue(
    table.roundNumber,
    value,
  );

  _is.ColumnValue<int, int> mysteryLocationId(int value) => _is.ColumnValue(
    table.mysteryLocationId,
    value,
  );

  _is.ColumnValue<String, String> optionSiteIdsJson(String value) =>
      _is.ColumnValue(
        table.optionSiteIdsJson,
        value,
      );

  _is.ColumnValue<String, String> optionNamesJson(String value) =>
      _is.ColumnValue(
        table.optionNamesJson,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> startedAt(DateTime value) =>
      _is.ColumnValue(
        table.startedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<bool, bool> isLocked(bool value) => _is.ColumnValue(
    table.isLocked,
    value,
  );
}

class StreetViewRoundTable extends _is.Table<int?> {
  StreetViewRoundTable({super.tableRelation})
    : super(tableName: 'street_view_rounds') {
    updateTable = StreetViewRoundUpdateTable(this);
    gameId = _is.ColumnInt(
      'gameId',
      this,
    );
    roundNumber = _is.ColumnInt(
      'roundNumber',
      this,
    );
    mysteryLocationId = _is.ColumnInt(
      'mysteryLocationId',
      this,
    );
    optionSiteIdsJson = _is.ColumnString(
      'optionSiteIdsJson',
      this,
    );
    optionNamesJson = _is.ColumnString(
      'optionNamesJson',
      this,
    );
    startedAt = _is.ColumnDateTime(
      'startedAt',
      this,
      hasDefault: true,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    isLocked = _is.ColumnBool(
      'isLocked',
      this,
      hasDefault: true,
    );
  }

  late final StreetViewRoundUpdateTable updateTable;

  late final _is.ColumnInt gameId;

  _iuo6a447.StreetViewGameTable? _game;

  late final _is.ColumnInt roundNumber;

  late final _is.ColumnInt mysteryLocationId;

  _i26ldrnz.MysteryLocationTable? _mysteryLocation;

  late final _is.ColumnString optionSiteIdsJson;

  late final _is.ColumnString optionNamesJson;

  late final _is.ColumnDateTime startedAt;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnBool isLocked;

  _iuo6a447.StreetViewGameTable get game {
    if (_game != null) return _game!;
    _game = _is.createRelationTable(
      relationFieldName: 'game',
      field: StreetViewRound.t.gameId,
      foreignField: _iuo6a447.StreetViewGame.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iuo6a447.StreetViewGameTable(tableRelation: foreignTableRelation),
    );
    return _game!;
  }

  _i26ldrnz.MysteryLocationTable get mysteryLocation {
    if (_mysteryLocation != null) return _mysteryLocation!;
    _mysteryLocation = _is.createRelationTable(
      relationFieldName: 'mysteryLocation',
      field: StreetViewRound.t.mysteryLocationId,
      foreignField: _i26ldrnz.MysteryLocation.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i26ldrnz.MysteryLocationTable(tableRelation: foreignTableRelation),
    );
    return _mysteryLocation!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    gameId,
    roundNumber,
    mysteryLocationId,
    optionSiteIdsJson,
    optionNamesJson,
    startedAt,
    expiresAt,
    isLocked,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'game') {
      return game;
    }
    if (relationField == 'mysteryLocation') {
      return mysteryLocation;
    }
    return null;
  }
}

class StreetViewRoundInclude extends _is.IncludeObject {
  StreetViewRoundInclude._({
    _iuo6a447.StreetViewGameInclude? game,
    _i26ldrnz.MysteryLocationInclude? mysteryLocation,
  }) {
    _game = game;
    _mysteryLocation = mysteryLocation;
  }

  _iuo6a447.StreetViewGameInclude? _game;

  _i26ldrnz.MysteryLocationInclude? _mysteryLocation;

  @override
  Map<String, _is.Include?> get includes => {
    'game': _game,
    'mysteryLocation': _mysteryLocation,
  };

  @override
  _is.Table<int?> get table => StreetViewRound.t;
}

class StreetViewRoundIncludeList extends _is.IncludeList {
  StreetViewRoundIncludeList._({
    _is.WhereExpressionBuilder<StreetViewRoundTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StreetViewRound.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StreetViewRound.t;
}

class StreetViewRoundRepository {
  const StreetViewRoundRepository._();

  final attachRow = const StreetViewRoundAttachRowRepository._();

  /// Returns a list of [StreetViewRound]s matching the given query parameters.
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
  Future<List<StreetViewRound>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewRoundTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewRoundTable>? orderBy,
    _is.OrderByListBuilder<StreetViewRoundTable>? orderByList,
    _is.Transaction? transaction,
    StreetViewRoundInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StreetViewRound>(
      where: where?.call(StreetViewRound.t),
      orderBy: orderBy?.call(StreetViewRound.t),
      orderByList: orderByList?.call(StreetViewRound.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StreetViewRound]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StreetViewRound.t`.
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
  _ida.Stream<List<StreetViewRound>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewRoundTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewRoundTable>? orderBy,
    _is.OrderByListBuilder<StreetViewRoundTable>? orderByList,
    StreetViewRoundInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StreetViewRound>(
      where: where?.call(StreetViewRound.t),
      orderBy: orderBy?.call(StreetViewRound.t),
      orderByList: orderByList?.call(StreetViewRound.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StreetViewRound] matching the given query parameters.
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
  Future<StreetViewRound?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewRoundTable>? where,
    int? offset,
    _is.OrderByBuilder<StreetViewRoundTable>? orderBy,
    _is.OrderByListBuilder<StreetViewRoundTable>? orderByList,
    _is.Transaction? transaction,
    StreetViewRoundInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StreetViewRound>(
      where: where?.call(StreetViewRound.t),
      orderBy: orderBy?.call(StreetViewRound.t),
      orderByList: orderByList?.call(StreetViewRound.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StreetViewRound] by its [id] or null if no such row exists.
  Future<StreetViewRound?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    StreetViewRoundInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StreetViewRound>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StreetViewRound]s in the list and returns the inserted rows.
  ///
  /// The returned [StreetViewRound]s will have their `id` fields set.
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
  Future<List<StreetViewRound>> insert(
    _is.DatabaseSession session,
    List<StreetViewRound> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StreetViewRound>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StreetViewRound] and returns the inserted row.
  ///
  /// The returned [StreetViewRound] will have its `id` field set.
  Future<StreetViewRound> insertRow(
    _is.DatabaseSession session,
    StreetViewRound row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StreetViewRound>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StreetViewRound]s in the list and returns the resulting rows.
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
  /// The returned [StreetViewRound]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StreetViewRound>> upsert(
    _is.DatabaseSession session,
    List<StreetViewRound> rows, {
    required _is.ColumnSelections<StreetViewRoundTable> conflictColumns,
    _is.ColumnSelections<StreetViewRoundTable>? updateColumns,
    _is.WhereExpressionBuilder<StreetViewRoundTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StreetViewRound>(
      rows,
      conflictColumns: conflictColumns(StreetViewRound.t),
      updateColumns: updateColumns?.call(StreetViewRound.t),
      updateWhere: updateWhere?.call(StreetViewRound.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StreetViewRound] and returns the resulting row.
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
  /// The returned [StreetViewRound] will have its `id` field set.
  Future<StreetViewRound?> upsertRow(
    _is.DatabaseSession session,
    StreetViewRound row, {
    required _is.ColumnSelections<StreetViewRoundTable> conflictColumns,
    _is.ColumnSelections<StreetViewRoundTable>? updateColumns,
    _is.WhereExpressionBuilder<StreetViewRoundTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StreetViewRound>(
      row,
      conflictColumns: conflictColumns(StreetViewRound.t),
      updateColumns: updateColumns?.call(StreetViewRound.t),
      updateWhere: updateWhere?.call(StreetViewRound.t),
      transaction: transaction,
    );
  }

  /// Updates all [StreetViewRound]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StreetViewRound>> update(
    _is.DatabaseSession session,
    List<StreetViewRound> rows, {
    _is.ColumnSelections<StreetViewRoundTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StreetViewRound>(
      rows,
      columns: columns?.call(StreetViewRound.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StreetViewRound]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StreetViewRound> updateRow(
    _is.DatabaseSession session,
    StreetViewRound row, {
    _is.ColumnSelections<StreetViewRoundTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StreetViewRound>(
      row,
      columns: columns?.call(StreetViewRound.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StreetViewRound] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StreetViewRound?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StreetViewRoundUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StreetViewRound>(
      id,
      columnValues: columnValues(StreetViewRound.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StreetViewRound]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StreetViewRound>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StreetViewRoundUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<StreetViewRoundTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewRoundTable>? orderBy,
    _is.OrderByListBuilder<StreetViewRoundTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StreetViewRound>(
      columnValues: columnValues(StreetViewRound.t.updateTable),
      where: where(StreetViewRound.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreetViewRound.t),
      orderByList: orderByList?.call(StreetViewRound.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StreetViewRound]s in the list and returns the deleted rows.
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
  Future<List<StreetViewRound>> delete(
    _is.DatabaseSession session,
    List<StreetViewRound> rows, {
    _is.OrderByBuilder<StreetViewRoundTable>? orderBy,
    _is.OrderByListBuilder<StreetViewRoundTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StreetViewRound>(
      rows,
      orderBy: orderBy?.call(StreetViewRound.t),
      orderByList: orderByList?.call(StreetViewRound.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StreetViewRound].
  Future<StreetViewRound> deleteRow(
    _is.DatabaseSession session,
    StreetViewRound row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StreetViewRound>(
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
  Future<List<StreetViewRound>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StreetViewRoundTable> where,
    _is.OrderByBuilder<StreetViewRoundTable>? orderBy,
    _is.OrderByListBuilder<StreetViewRoundTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StreetViewRound>(
      where: where(StreetViewRound.t),
      orderBy: orderBy?.call(StreetViewRound.t),
      orderByList: orderByList?.call(StreetViewRound.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewRoundTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StreetViewRound>(
      where: where?.call(StreetViewRound.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StreetViewRound] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StreetViewRoundTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StreetViewRound>(
      where: where(StreetViewRound.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class StreetViewRoundAttachRowRepository {
  const StreetViewRoundAttachRowRepository._();

  /// Creates a relation between the given [StreetViewRound] and [StreetViewGame]
  /// by setting the [StreetViewRound]'s foreign key `gameId` to refer to the [StreetViewGame].
  Future<void> game(
    _is.DatabaseSession session,
    StreetViewRound streetViewRound,
    _iuo6a447.StreetViewGame game, {
    _is.Transaction? transaction,
  }) async {
    if (streetViewRound.id == null) {
      throw ArgumentError.notNull('streetViewRound.id');
    }
    if (game.id == null) {
      throw ArgumentError.notNull('game.id');
    }

    var $streetViewRound = streetViewRound.copyWith(gameId: game.id);
    await session.db.updateRow<StreetViewRound>(
      $streetViewRound,
      columns: [StreetViewRound.t.gameId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [StreetViewRound] and [MysteryLocation]
  /// by setting the [StreetViewRound]'s foreign key `mysteryLocationId` to refer to the [MysteryLocation].
  Future<void> mysteryLocation(
    _is.DatabaseSession session,
    StreetViewRound streetViewRound,
    _i26ldrnz.MysteryLocation mysteryLocation, {
    _is.Transaction? transaction,
  }) async {
    if (streetViewRound.id == null) {
      throw ArgumentError.notNull('streetViewRound.id');
    }
    if (mysteryLocation.id == null) {
      throw ArgumentError.notNull('mysteryLocation.id');
    }

    var $streetViewRound = streetViewRound.copyWith(
      mysteryLocationId: mysteryLocation.id,
    );
    await session.db.updateRow<StreetViewRound>(
      $streetViewRound,
      columns: [StreetViewRound.t.mysteryLocationId],
      transaction: transaction,
    );
  }
}
