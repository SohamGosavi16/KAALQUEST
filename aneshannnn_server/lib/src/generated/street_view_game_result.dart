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
import 'street_view_game.dart' as _iuo6a447;
import 'user_profile.dart' as _ir2mn8w1;

/// Final persisted result for a completed StreetViewGame.
abstract class StreetViewGameResult
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StreetViewGameResult._({
    this.id,
    required this.gameId,
    this.game,
    required this.userProfileId,
    this.userProfile,
    required this.totalScore,
    required this.correctMonumentsCount,
    required this.averageDistanceMeters,
    required this.xpAwarded,
    DateTime? completedAt,
  }) : completedAt = completedAt ?? DateTime.now();

  factory StreetViewGameResult({
    int? id,
    required int gameId,
    _iuo6a447.StreetViewGame? game,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    required int totalScore,
    required int correctMonumentsCount,
    required double averageDistanceMeters,
    required int xpAwarded,
    DateTime? completedAt,
  }) = _StreetViewGameResultImpl;

  factory StreetViewGameResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StreetViewGameResult(
      id: jsonSerialization['id'] as int?,
      gameId: jsonSerialization['gameId'] as int,
      game: jsonSerialization['game'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_iuo6a447.StreetViewGame>(
              jsonSerialization['game'],
            ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      userProfile: jsonSerialization['userProfile'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['userProfile'],
            ),
      totalScore: jsonSerialization['totalScore'] as int,
      correctMonumentsCount: jsonSerialization['correctMonumentsCount'] as int,
      averageDistanceMeters: (jsonSerialization['averageDistanceMeters'] as num)
          .toDouble(),
      xpAwarded: jsonSerialization['xpAwarded'] as int,
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  static final t = StreetViewGameResultTable();

  static const db = StreetViewGameResultRepository._();

  @override
  int? id;

  int gameId;

  _iuo6a447.StreetViewGame? game;

  int userProfileId;

  _ir2mn8w1.UserProfile? userProfile;

  int totalScore;

  int correctMonumentsCount;

  double averageDistanceMeters;

  int xpAwarded;

  DateTime completedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StreetViewGameResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StreetViewGameResult copyWith({
    int? id,
    int? gameId,
    _iuo6a447.StreetViewGame? game =
        const _UndefinedStreetViewGameResult$game(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedStreetViewGameResult$userProfile(),
    int? totalScore,
    int? correctMonumentsCount,
    double? averageDistanceMeters,
    int? xpAwarded,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreetViewGameResult',
      if (id != null) 'id': id,
      'gameId': gameId,
      if (game != null) 'game': game?.toJson(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJson(),
      'totalScore': totalScore,
      'correctMonumentsCount': correctMonumentsCount,
      'averageDistanceMeters': averageDistanceMeters,
      'xpAwarded': xpAwarded,
      'completedAt': completedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreetViewGameResult',
      if (id != null) 'id': id,
      'gameId': gameId,
      if (game != null) 'game': game?.toJsonForProtocol(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJsonForProtocol(),
      'totalScore': totalScore,
      'correctMonumentsCount': correctMonumentsCount,
      'averageDistanceMeters': averageDistanceMeters,
      'xpAwarded': xpAwarded,
      'completedAt': completedAt.toJson(),
    };
  }

  static StreetViewGameResultInclude include({
    _iuo6a447.StreetViewGameInclude? game,
    _ir2mn8w1.UserProfileInclude? userProfile,
  }) {
    return StreetViewGameResultInclude._(
      game: game,
      userProfile: userProfile,
    );
  }

  static StreetViewGameResultIncludeList includeList({
    _is.WhereExpressionBuilder<StreetViewGameResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewGameResultTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGameResultTable>? orderByList,
    StreetViewGameResultInclude? include,
  }) {
    return StreetViewGameResultIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreetViewGameResult.t),
      orderByList: orderByList?.call(StreetViewGameResult.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStreetViewGameResult$game extends _is.UndefinedSentinel
    implements _iuo6a447.StreetViewGame {
  const _UndefinedStreetViewGameResult$game();
}

class _UndefinedStreetViewGameResult$userProfile extends _is.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedStreetViewGameResult$userProfile();
}

class _StreetViewGameResultImpl extends StreetViewGameResult {
  _StreetViewGameResultImpl({
    int? id,
    required int gameId,
    _iuo6a447.StreetViewGame? game,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    required int totalScore,
    required int correctMonumentsCount,
    required double averageDistanceMeters,
    required int xpAwarded,
    DateTime? completedAt,
  }) : super._(
         id: id,
         gameId: gameId,
         game: game,
         userProfileId: userProfileId,
         userProfile: userProfile,
         totalScore: totalScore,
         correctMonumentsCount: correctMonumentsCount,
         averageDistanceMeters: averageDistanceMeters,
         xpAwarded: xpAwarded,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [StreetViewGameResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StreetViewGameResult copyWith({
    Object? id = _Undefined,
    int? gameId,
    _iuo6a447.StreetViewGame? game =
        const _UndefinedStreetViewGameResult$game(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedStreetViewGameResult$userProfile(),
    int? totalScore,
    int? correctMonumentsCount,
    double? averageDistanceMeters,
    int? xpAwarded,
    DateTime? completedAt,
  }) {
    return StreetViewGameResult(
      id: id is int? ? id : this.id,
      gameId: gameId ?? this.gameId,
      game: game is _is.UndefinedSentinel ? this.game?.copyWith() : game,
      userProfileId: userProfileId ?? this.userProfileId,
      userProfile: userProfile is _is.UndefinedSentinel
          ? this.userProfile?.copyWith()
          : userProfile,
      totalScore: totalScore ?? this.totalScore,
      correctMonumentsCount:
          correctMonumentsCount ?? this.correctMonumentsCount,
      averageDistanceMeters:
          averageDistanceMeters ?? this.averageDistanceMeters,
      xpAwarded: xpAwarded ?? this.xpAwarded,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}

class StreetViewGameResultUpdateTable
    extends _is.UpdateTable<StreetViewGameResultTable> {
  StreetViewGameResultUpdateTable(super.table);

  _is.ColumnValue<int, int> gameId(int value) => _is.ColumnValue(
    table.gameId,
    value,
  );

  _is.ColumnValue<int, int> userProfileId(int value) => _is.ColumnValue(
    table.userProfileId,
    value,
  );

  _is.ColumnValue<int, int> totalScore(int value) => _is.ColumnValue(
    table.totalScore,
    value,
  );

  _is.ColumnValue<int, int> correctMonumentsCount(int value) => _is.ColumnValue(
    table.correctMonumentsCount,
    value,
  );

  _is.ColumnValue<double, double> averageDistanceMeters(double value) =>
      _is.ColumnValue(
        table.averageDistanceMeters,
        value,
      );

  _is.ColumnValue<int, int> xpAwarded(int value) => _is.ColumnValue(
    table.xpAwarded,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> completedAt(DateTime value) =>
      _is.ColumnValue(
        table.completedAt,
        value,
      );
}

class StreetViewGameResultTable extends _is.Table<int?> {
  StreetViewGameResultTable({super.tableRelation})
    : super(tableName: 'street_view_game_results') {
    updateTable = StreetViewGameResultUpdateTable(this);
    gameId = _is.ColumnInt(
      'gameId',
      this,
    );
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    totalScore = _is.ColumnInt(
      'totalScore',
      this,
    );
    correctMonumentsCount = _is.ColumnInt(
      'correctMonumentsCount',
      this,
    );
    averageDistanceMeters = _is.ColumnDouble(
      'averageDistanceMeters',
      this,
    );
    xpAwarded = _is.ColumnInt(
      'xpAwarded',
      this,
    );
    completedAt = _is.ColumnDateTime(
      'completedAt',
      this,
      hasDefault: true,
    );
  }

  late final StreetViewGameResultUpdateTable updateTable;

  late final _is.ColumnInt gameId;

  _iuo6a447.StreetViewGameTable? _game;

  late final _is.ColumnInt userProfileId;

  _ir2mn8w1.UserProfileTable? _userProfile;

  late final _is.ColumnInt totalScore;

  late final _is.ColumnInt correctMonumentsCount;

  late final _is.ColumnDouble averageDistanceMeters;

  late final _is.ColumnInt xpAwarded;

  late final _is.ColumnDateTime completedAt;

  _iuo6a447.StreetViewGameTable get game {
    if (_game != null) return _game!;
    _game = _is.createRelationTable(
      relationFieldName: 'game',
      field: StreetViewGameResult.t.gameId,
      foreignField: _iuo6a447.StreetViewGame.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iuo6a447.StreetViewGameTable(tableRelation: foreignTableRelation),
    );
    return _game!;
  }

  _ir2mn8w1.UserProfileTable get userProfile {
    if (_userProfile != null) return _userProfile!;
    _userProfile = _is.createRelationTable(
      relationFieldName: 'userProfile',
      field: StreetViewGameResult.t.userProfileId,
      foreignField: _ir2mn8w1.UserProfile.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ir2mn8w1.UserProfileTable(tableRelation: foreignTableRelation),
    );
    return _userProfile!;
  }

  @override
  List<_is.Column> get columns => [
    id,
    gameId,
    userProfileId,
    totalScore,
    correctMonumentsCount,
    averageDistanceMeters,
    xpAwarded,
    completedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'game') {
      return game;
    }
    if (relationField == 'userProfile') {
      return userProfile;
    }
    return null;
  }
}

class StreetViewGameResultInclude extends _is.IncludeObject {
  StreetViewGameResultInclude._({
    _iuo6a447.StreetViewGameInclude? game,
    _ir2mn8w1.UserProfileInclude? userProfile,
  }) {
    _game = game;
    _userProfile = userProfile;
  }

  _iuo6a447.StreetViewGameInclude? _game;

  _ir2mn8w1.UserProfileInclude? _userProfile;

  @override
  Map<String, _is.Include?> get includes => {
    'game': _game,
    'userProfile': _userProfile,
  };

  @override
  _is.Table<int?> get table => StreetViewGameResult.t;
}

class StreetViewGameResultIncludeList extends _is.IncludeList {
  StreetViewGameResultIncludeList._({
    _is.WhereExpressionBuilder<StreetViewGameResultTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StreetViewGameResult.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StreetViewGameResult.t;
}

class StreetViewGameResultRepository {
  const StreetViewGameResultRepository._();

  final attachRow = const StreetViewGameResultAttachRowRepository._();

  /// Returns a list of [StreetViewGameResult]s matching the given query parameters.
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
  Future<List<StreetViewGameResult>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewGameResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewGameResultTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGameResultTable>? orderByList,
    _is.Transaction? transaction,
    StreetViewGameResultInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StreetViewGameResult>(
      where: where?.call(StreetViewGameResult.t),
      orderBy: orderBy?.call(StreetViewGameResult.t),
      orderByList: orderByList?.call(StreetViewGameResult.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StreetViewGameResult]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StreetViewGameResult.t`.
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
  _ida.Stream<List<StreetViewGameResult>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewGameResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewGameResultTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGameResultTable>? orderByList,
    StreetViewGameResultInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StreetViewGameResult>(
      where: where?.call(StreetViewGameResult.t),
      orderBy: orderBy?.call(StreetViewGameResult.t),
      orderByList: orderByList?.call(StreetViewGameResult.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StreetViewGameResult] matching the given query parameters.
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
  Future<StreetViewGameResult?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewGameResultTable>? where,
    int? offset,
    _is.OrderByBuilder<StreetViewGameResultTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGameResultTable>? orderByList,
    _is.Transaction? transaction,
    StreetViewGameResultInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StreetViewGameResult>(
      where: where?.call(StreetViewGameResult.t),
      orderBy: orderBy?.call(StreetViewGameResult.t),
      orderByList: orderByList?.call(StreetViewGameResult.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StreetViewGameResult] by its [id] or null if no such row exists.
  Future<StreetViewGameResult?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    StreetViewGameResultInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StreetViewGameResult>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StreetViewGameResult]s in the list and returns the inserted rows.
  ///
  /// The returned [StreetViewGameResult]s will have their `id` fields set.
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
  Future<List<StreetViewGameResult>> insert(
    _is.DatabaseSession session,
    List<StreetViewGameResult> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StreetViewGameResult>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StreetViewGameResult] and returns the inserted row.
  ///
  /// The returned [StreetViewGameResult] will have its `id` field set.
  Future<StreetViewGameResult> insertRow(
    _is.DatabaseSession session,
    StreetViewGameResult row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StreetViewGameResult>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StreetViewGameResult]s in the list and returns the resulting rows.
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
  /// The returned [StreetViewGameResult]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StreetViewGameResult>> upsert(
    _is.DatabaseSession session,
    List<StreetViewGameResult> rows, {
    required _is.ColumnSelections<StreetViewGameResultTable> conflictColumns,
    _is.ColumnSelections<StreetViewGameResultTable>? updateColumns,
    _is.WhereExpressionBuilder<StreetViewGameResultTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StreetViewGameResult>(
      rows,
      conflictColumns: conflictColumns(StreetViewGameResult.t),
      updateColumns: updateColumns?.call(StreetViewGameResult.t),
      updateWhere: updateWhere?.call(StreetViewGameResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StreetViewGameResult] and returns the resulting row.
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
  /// The returned [StreetViewGameResult] will have its `id` field set.
  Future<StreetViewGameResult?> upsertRow(
    _is.DatabaseSession session,
    StreetViewGameResult row, {
    required _is.ColumnSelections<StreetViewGameResultTable> conflictColumns,
    _is.ColumnSelections<StreetViewGameResultTable>? updateColumns,
    _is.WhereExpressionBuilder<StreetViewGameResultTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StreetViewGameResult>(
      row,
      conflictColumns: conflictColumns(StreetViewGameResult.t),
      updateColumns: updateColumns?.call(StreetViewGameResult.t),
      updateWhere: updateWhere?.call(StreetViewGameResult.t),
      transaction: transaction,
    );
  }

  /// Updates all [StreetViewGameResult]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StreetViewGameResult>> update(
    _is.DatabaseSession session,
    List<StreetViewGameResult> rows, {
    _is.ColumnSelections<StreetViewGameResultTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StreetViewGameResult>(
      rows,
      columns: columns?.call(StreetViewGameResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StreetViewGameResult]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StreetViewGameResult> updateRow(
    _is.DatabaseSession session,
    StreetViewGameResult row, {
    _is.ColumnSelections<StreetViewGameResultTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StreetViewGameResult>(
      row,
      columns: columns?.call(StreetViewGameResult.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StreetViewGameResult] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StreetViewGameResult?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StreetViewGameResultUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StreetViewGameResult>(
      id,
      columnValues: columnValues(StreetViewGameResult.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StreetViewGameResult]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StreetViewGameResult>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StreetViewGameResultUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<StreetViewGameResultTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewGameResultTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGameResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StreetViewGameResult>(
      columnValues: columnValues(StreetViewGameResult.t.updateTable),
      where: where(StreetViewGameResult.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreetViewGameResult.t),
      orderByList: orderByList?.call(StreetViewGameResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StreetViewGameResult]s in the list and returns the deleted rows.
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
  Future<List<StreetViewGameResult>> delete(
    _is.DatabaseSession session,
    List<StreetViewGameResult> rows, {
    _is.OrderByBuilder<StreetViewGameResultTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGameResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StreetViewGameResult>(
      rows,
      orderBy: orderBy?.call(StreetViewGameResult.t),
      orderByList: orderByList?.call(StreetViewGameResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StreetViewGameResult].
  Future<StreetViewGameResult> deleteRow(
    _is.DatabaseSession session,
    StreetViewGameResult row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StreetViewGameResult>(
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
  Future<List<StreetViewGameResult>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StreetViewGameResultTable> where,
    _is.OrderByBuilder<StreetViewGameResultTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGameResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StreetViewGameResult>(
      where: where(StreetViewGameResult.t),
      orderBy: orderBy?.call(StreetViewGameResult.t),
      orderByList: orderByList?.call(StreetViewGameResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewGameResultTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StreetViewGameResult>(
      where: where?.call(StreetViewGameResult.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StreetViewGameResult] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StreetViewGameResultTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StreetViewGameResult>(
      where: where(StreetViewGameResult.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class StreetViewGameResultAttachRowRepository {
  const StreetViewGameResultAttachRowRepository._();

  /// Creates a relation between the given [StreetViewGameResult] and [StreetViewGame]
  /// by setting the [StreetViewGameResult]'s foreign key `gameId` to refer to the [StreetViewGame].
  Future<void> game(
    _is.DatabaseSession session,
    StreetViewGameResult streetViewGameResult,
    _iuo6a447.StreetViewGame game, {
    _is.Transaction? transaction,
  }) async {
    if (streetViewGameResult.id == null) {
      throw ArgumentError.notNull('streetViewGameResult.id');
    }
    if (game.id == null) {
      throw ArgumentError.notNull('game.id');
    }

    var $streetViewGameResult = streetViewGameResult.copyWith(gameId: game.id);
    await session.db.updateRow<StreetViewGameResult>(
      $streetViewGameResult,
      columns: [StreetViewGameResult.t.gameId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [StreetViewGameResult] and [UserProfile]
  /// by setting the [StreetViewGameResult]'s foreign key `userProfileId` to refer to the [UserProfile].
  Future<void> userProfile(
    _is.DatabaseSession session,
    StreetViewGameResult streetViewGameResult,
    _ir2mn8w1.UserProfile userProfile, {
    _is.Transaction? transaction,
  }) async {
    if (streetViewGameResult.id == null) {
      throw ArgumentError.notNull('streetViewGameResult.id');
    }
    if (userProfile.id == null) {
      throw ArgumentError.notNull('userProfile.id');
    }

    var $streetViewGameResult = streetViewGameResult.copyWith(
      userProfileId: userProfile.id,
    );
    await session.db.updateRow<StreetViewGameResult>(
      $streetViewGameResult,
      columns: [StreetViewGameResult.t.userProfileId],
      transaction: transaction,
    );
  }
}
