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
import 'street_view_round.dart' as _iq4395q9;
import 'user_profile.dart' as _ir2mn8w1;

/// Player's submitted monument & map coordinate guess for a StreetViewRound.
abstract class StreetViewGuess
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StreetViewGuess._({
    this.id,
    required this.roundId,
    this.round,
    required this.userProfileId,
    this.userProfile,
    this.guessedSiteId,
    this.guessedLatitude,
    this.guessedLongitude,
    this.distanceMeters,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    DateTime? submittedAt,
  }) : monumentScore = monumentScore ?? 0,
       locationScore = locationScore ?? 0,
       totalScore = totalScore ?? 0,
       isCorrectMonument = isCorrectMonument ?? false,
       isTimedOut = isTimedOut ?? false,
       submittedAt = submittedAt ?? DateTime.now();

  factory StreetViewGuess({
    int? id,
    required int roundId,
    _iq4395q9.StreetViewRound? round,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceMeters,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    DateTime? submittedAt,
  }) = _StreetViewGuessImpl;

  factory StreetViewGuess.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreetViewGuess(
      id: jsonSerialization['id'] as int?,
      roundId: jsonSerialization['roundId'] as int,
      round: jsonSerialization['round'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_iq4395q9.StreetViewRound>(
              jsonSerialization['round'],
            ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      userProfile: jsonSerialization['userProfile'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['userProfile'],
            ),
      guessedSiteId: jsonSerialization['guessedSiteId'] as int?,
      guessedLatitude: (jsonSerialization['guessedLatitude'] as num?)
          ?.toDouble(),
      guessedLongitude: (jsonSerialization['guessedLongitude'] as num?)
          ?.toDouble(),
      distanceMeters: (jsonSerialization['distanceMeters'] as num?)?.toDouble(),
      monumentScore: jsonSerialization['monumentScore'] as int?,
      locationScore: jsonSerialization['locationScore'] as int?,
      totalScore: jsonSerialization['totalScore'] as int?,
      isCorrectMonument: jsonSerialization['isCorrectMonument'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isCorrectMonument'],
            ),
      isTimedOut: jsonSerialization['isTimedOut'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isTimedOut']),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
    );
  }

  static final t = StreetViewGuessTable();

  static const db = StreetViewGuessRepository._();

  @override
  int? id;

  int roundId;

  _iq4395q9.StreetViewRound? round;

  int userProfileId;

  _ir2mn8w1.UserProfile? userProfile;

  int? guessedSiteId;

  double? guessedLatitude;

  double? guessedLongitude;

  double? distanceMeters;

  int monumentScore;

  int locationScore;

  int totalScore;

  bool isCorrectMonument;

  bool isTimedOut;

  DateTime submittedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StreetViewGuess]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StreetViewGuess copyWith({
    int? id,
    int? roundId,
    _iq4395q9.StreetViewRound? round = const _UndefinedStreetViewGuess$round(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedStreetViewGuess$userProfile(),
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceMeters,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    DateTime? submittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreetViewGuess',
      if (id != null) 'id': id,
      'roundId': roundId,
      if (round != null) 'round': round?.toJson(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJson(),
      if (guessedSiteId != null) 'guessedSiteId': guessedSiteId,
      if (guessedLatitude != null) 'guessedLatitude': guessedLatitude,
      if (guessedLongitude != null) 'guessedLongitude': guessedLongitude,
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'monumentScore': monumentScore,
      'locationScore': locationScore,
      'totalScore': totalScore,
      'isCorrectMonument': isCorrectMonument,
      'isTimedOut': isTimedOut,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreetViewGuess',
      if (id != null) 'id': id,
      'roundId': roundId,
      if (round != null) 'round': round?.toJsonForProtocol(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJsonForProtocol(),
      if (guessedSiteId != null) 'guessedSiteId': guessedSiteId,
      if (guessedLatitude != null) 'guessedLatitude': guessedLatitude,
      if (guessedLongitude != null) 'guessedLongitude': guessedLongitude,
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'monumentScore': monumentScore,
      'locationScore': locationScore,
      'totalScore': totalScore,
      'isCorrectMonument': isCorrectMonument,
      'isTimedOut': isTimedOut,
      'submittedAt': submittedAt.toJson(),
    };
  }

  static StreetViewGuessInclude include({
    _iq4395q9.StreetViewRoundInclude? round,
    _ir2mn8w1.UserProfileInclude? userProfile,
  }) {
    return StreetViewGuessInclude._(
      round: round,
      userProfile: userProfile,
    );
  }

  static StreetViewGuessIncludeList includeList({
    _is.WhereExpressionBuilder<StreetViewGuessTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewGuessTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGuessTable>? orderByList,
    StreetViewGuessInclude? include,
  }) {
    return StreetViewGuessIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreetViewGuess.t),
      orderByList: orderByList?.call(StreetViewGuess.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStreetViewGuess$round extends _is.UndefinedSentinel
    implements _iq4395q9.StreetViewRound {
  const _UndefinedStreetViewGuess$round();
}

class _UndefinedStreetViewGuess$userProfile extends _is.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedStreetViewGuess$userProfile();
}

class _StreetViewGuessImpl extends StreetViewGuess {
  _StreetViewGuessImpl({
    int? id,
    required int roundId,
    _iq4395q9.StreetViewRound? round,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceMeters,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    DateTime? submittedAt,
  }) : super._(
         id: id,
         roundId: roundId,
         round: round,
         userProfileId: userProfileId,
         userProfile: userProfile,
         guessedSiteId: guessedSiteId,
         guessedLatitude: guessedLatitude,
         guessedLongitude: guessedLongitude,
         distanceMeters: distanceMeters,
         monumentScore: monumentScore,
         locationScore: locationScore,
         totalScore: totalScore,
         isCorrectMonument: isCorrectMonument,
         isTimedOut: isTimedOut,
         submittedAt: submittedAt,
       );

  /// Returns a shallow copy of this [StreetViewGuess]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StreetViewGuess copyWith({
    Object? id = _Undefined,
    int? roundId,
    _iq4395q9.StreetViewRound? round = const _UndefinedStreetViewGuess$round(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedStreetViewGuess$userProfile(),
    Object? guessedSiteId = _Undefined,
    Object? guessedLatitude = _Undefined,
    Object? guessedLongitude = _Undefined,
    Object? distanceMeters = _Undefined,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    DateTime? submittedAt,
  }) {
    return StreetViewGuess(
      id: id is int? ? id : this.id,
      roundId: roundId ?? this.roundId,
      round: round is _is.UndefinedSentinel ? this.round?.copyWith() : round,
      userProfileId: userProfileId ?? this.userProfileId,
      userProfile: userProfile is _is.UndefinedSentinel
          ? this.userProfile?.copyWith()
          : userProfile,
      guessedSiteId: guessedSiteId is int? ? guessedSiteId : this.guessedSiteId,
      guessedLatitude: guessedLatitude is double?
          ? guessedLatitude
          : this.guessedLatitude,
      guessedLongitude: guessedLongitude is double?
          ? guessedLongitude
          : this.guessedLongitude,
      distanceMeters: distanceMeters is double?
          ? distanceMeters
          : this.distanceMeters,
      monumentScore: monumentScore ?? this.monumentScore,
      locationScore: locationScore ?? this.locationScore,
      totalScore: totalScore ?? this.totalScore,
      isCorrectMonument: isCorrectMonument ?? this.isCorrectMonument,
      isTimedOut: isTimedOut ?? this.isTimedOut,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}

class StreetViewGuessUpdateTable extends _is.UpdateTable<StreetViewGuessTable> {
  StreetViewGuessUpdateTable(super.table);

  _is.ColumnValue<int, int> roundId(int value) => _is.ColumnValue(
    table.roundId,
    value,
  );

  _is.ColumnValue<int, int> userProfileId(int value) => _is.ColumnValue(
    table.userProfileId,
    value,
  );

  _is.ColumnValue<int, int> guessedSiteId(int? value) => _is.ColumnValue(
    table.guessedSiteId,
    value,
  );

  _is.ColumnValue<double, double> guessedLatitude(double? value) =>
      _is.ColumnValue(
        table.guessedLatitude,
        value,
      );

  _is.ColumnValue<double, double> guessedLongitude(double? value) =>
      _is.ColumnValue(
        table.guessedLongitude,
        value,
      );

  _is.ColumnValue<double, double> distanceMeters(double? value) =>
      _is.ColumnValue(
        table.distanceMeters,
        value,
      );

  _is.ColumnValue<int, int> monumentScore(int value) => _is.ColumnValue(
    table.monumentScore,
    value,
  );

  _is.ColumnValue<int, int> locationScore(int value) => _is.ColumnValue(
    table.locationScore,
    value,
  );

  _is.ColumnValue<int, int> totalScore(int value) => _is.ColumnValue(
    table.totalScore,
    value,
  );

  _is.ColumnValue<bool, bool> isCorrectMonument(bool value) => _is.ColumnValue(
    table.isCorrectMonument,
    value,
  );

  _is.ColumnValue<bool, bool> isTimedOut(bool value) => _is.ColumnValue(
    table.isTimedOut,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime value) =>
      _is.ColumnValue(
        table.submittedAt,
        value,
      );
}

class StreetViewGuessTable extends _is.Table<int?> {
  StreetViewGuessTable({super.tableRelation})
    : super(tableName: 'street_view_guesses') {
    updateTable = StreetViewGuessUpdateTable(this);
    roundId = _is.ColumnInt(
      'roundId',
      this,
    );
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    guessedSiteId = _is.ColumnInt(
      'guessedSiteId',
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
    distanceMeters = _is.ColumnDouble(
      'distanceMeters',
      this,
    );
    monumentScore = _is.ColumnInt(
      'monumentScore',
      this,
      hasDefault: true,
    );
    locationScore = _is.ColumnInt(
      'locationScore',
      this,
      hasDefault: true,
    );
    totalScore = _is.ColumnInt(
      'totalScore',
      this,
      hasDefault: true,
    );
    isCorrectMonument = _is.ColumnBool(
      'isCorrectMonument',
      this,
      hasDefault: true,
    );
    isTimedOut = _is.ColumnBool(
      'isTimedOut',
      this,
      hasDefault: true,
    );
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
      this,
      hasDefault: true,
    );
  }

  late final StreetViewGuessUpdateTable updateTable;

  late final _is.ColumnInt roundId;

  _iq4395q9.StreetViewRoundTable? _round;

  late final _is.ColumnInt userProfileId;

  _ir2mn8w1.UserProfileTable? _userProfile;

  late final _is.ColumnInt guessedSiteId;

  late final _is.ColumnDouble guessedLatitude;

  late final _is.ColumnDouble guessedLongitude;

  late final _is.ColumnDouble distanceMeters;

  late final _is.ColumnInt monumentScore;

  late final _is.ColumnInt locationScore;

  late final _is.ColumnInt totalScore;

  late final _is.ColumnBool isCorrectMonument;

  late final _is.ColumnBool isTimedOut;

  late final _is.ColumnDateTime submittedAt;

  _iq4395q9.StreetViewRoundTable get round {
    if (_round != null) return _round!;
    _round = _is.createRelationTable(
      relationFieldName: 'round',
      field: StreetViewGuess.t.roundId,
      foreignField: _iq4395q9.StreetViewRound.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _iq4395q9.StreetViewRoundTable(tableRelation: foreignTableRelation),
    );
    return _round!;
  }

  _ir2mn8w1.UserProfileTable get userProfile {
    if (_userProfile != null) return _userProfile!;
    _userProfile = _is.createRelationTable(
      relationFieldName: 'userProfile',
      field: StreetViewGuess.t.userProfileId,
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
    roundId,
    userProfileId,
    guessedSiteId,
    guessedLatitude,
    guessedLongitude,
    distanceMeters,
    monumentScore,
    locationScore,
    totalScore,
    isCorrectMonument,
    isTimedOut,
    submittedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'round') {
      return round;
    }
    if (relationField == 'userProfile') {
      return userProfile;
    }
    return null;
  }
}

class StreetViewGuessInclude extends _is.IncludeObject {
  StreetViewGuessInclude._({
    _iq4395q9.StreetViewRoundInclude? round,
    _ir2mn8w1.UserProfileInclude? userProfile,
  }) {
    _round = round;
    _userProfile = userProfile;
  }

  _iq4395q9.StreetViewRoundInclude? _round;

  _ir2mn8w1.UserProfileInclude? _userProfile;

  @override
  Map<String, _is.Include?> get includes => {
    'round': _round,
    'userProfile': _userProfile,
  };

  @override
  _is.Table<int?> get table => StreetViewGuess.t;
}

class StreetViewGuessIncludeList extends _is.IncludeList {
  StreetViewGuessIncludeList._({
    _is.WhereExpressionBuilder<StreetViewGuessTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StreetViewGuess.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StreetViewGuess.t;
}

class StreetViewGuessRepository {
  const StreetViewGuessRepository._();

  final attachRow = const StreetViewGuessAttachRowRepository._();

  /// Returns a list of [StreetViewGuess]s matching the given query parameters.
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
  Future<List<StreetViewGuess>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewGuessTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewGuessTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGuessTable>? orderByList,
    _is.Transaction? transaction,
    StreetViewGuessInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StreetViewGuess>(
      where: where?.call(StreetViewGuess.t),
      orderBy: orderBy?.call(StreetViewGuess.t),
      orderByList: orderByList?.call(StreetViewGuess.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StreetViewGuess]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StreetViewGuess.t`.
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
  _ida.Stream<List<StreetViewGuess>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewGuessTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewGuessTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGuessTable>? orderByList,
    StreetViewGuessInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StreetViewGuess>(
      where: where?.call(StreetViewGuess.t),
      orderBy: orderBy?.call(StreetViewGuess.t),
      orderByList: orderByList?.call(StreetViewGuess.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StreetViewGuess] matching the given query parameters.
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
  Future<StreetViewGuess?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewGuessTable>? where,
    int? offset,
    _is.OrderByBuilder<StreetViewGuessTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGuessTable>? orderByList,
    _is.Transaction? transaction,
    StreetViewGuessInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StreetViewGuess>(
      where: where?.call(StreetViewGuess.t),
      orderBy: orderBy?.call(StreetViewGuess.t),
      orderByList: orderByList?.call(StreetViewGuess.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StreetViewGuess] by its [id] or null if no such row exists.
  Future<StreetViewGuess?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    StreetViewGuessInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StreetViewGuess>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StreetViewGuess]s in the list and returns the inserted rows.
  ///
  /// The returned [StreetViewGuess]s will have their `id` fields set.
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
  Future<List<StreetViewGuess>> insert(
    _is.DatabaseSession session,
    List<StreetViewGuess> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StreetViewGuess>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StreetViewGuess] and returns the inserted row.
  ///
  /// The returned [StreetViewGuess] will have its `id` field set.
  Future<StreetViewGuess> insertRow(
    _is.DatabaseSession session,
    StreetViewGuess row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StreetViewGuess>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StreetViewGuess]s in the list and returns the resulting rows.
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
  /// The returned [StreetViewGuess]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StreetViewGuess>> upsert(
    _is.DatabaseSession session,
    List<StreetViewGuess> rows, {
    required _is.ColumnSelections<StreetViewGuessTable> conflictColumns,
    _is.ColumnSelections<StreetViewGuessTable>? updateColumns,
    _is.WhereExpressionBuilder<StreetViewGuessTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StreetViewGuess>(
      rows,
      conflictColumns: conflictColumns(StreetViewGuess.t),
      updateColumns: updateColumns?.call(StreetViewGuess.t),
      updateWhere: updateWhere?.call(StreetViewGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StreetViewGuess] and returns the resulting row.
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
  /// The returned [StreetViewGuess] will have its `id` field set.
  Future<StreetViewGuess?> upsertRow(
    _is.DatabaseSession session,
    StreetViewGuess row, {
    required _is.ColumnSelections<StreetViewGuessTable> conflictColumns,
    _is.ColumnSelections<StreetViewGuessTable>? updateColumns,
    _is.WhereExpressionBuilder<StreetViewGuessTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StreetViewGuess>(
      row,
      conflictColumns: conflictColumns(StreetViewGuess.t),
      updateColumns: updateColumns?.call(StreetViewGuess.t),
      updateWhere: updateWhere?.call(StreetViewGuess.t),
      transaction: transaction,
    );
  }

  /// Updates all [StreetViewGuess]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StreetViewGuess>> update(
    _is.DatabaseSession session,
    List<StreetViewGuess> rows, {
    _is.ColumnSelections<StreetViewGuessTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StreetViewGuess>(
      rows,
      columns: columns?.call(StreetViewGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StreetViewGuess]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StreetViewGuess> updateRow(
    _is.DatabaseSession session,
    StreetViewGuess row, {
    _is.ColumnSelections<StreetViewGuessTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StreetViewGuess>(
      row,
      columns: columns?.call(StreetViewGuess.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StreetViewGuess] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StreetViewGuess?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StreetViewGuessUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StreetViewGuess>(
      id,
      columnValues: columnValues(StreetViewGuess.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StreetViewGuess]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StreetViewGuess>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StreetViewGuessUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<StreetViewGuessTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StreetViewGuessTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGuessTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StreetViewGuess>(
      columnValues: columnValues(StreetViewGuess.t.updateTable),
      where: where(StreetViewGuess.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StreetViewGuess.t),
      orderByList: orderByList?.call(StreetViewGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StreetViewGuess]s in the list and returns the deleted rows.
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
  Future<List<StreetViewGuess>> delete(
    _is.DatabaseSession session,
    List<StreetViewGuess> rows, {
    _is.OrderByBuilder<StreetViewGuessTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGuessTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StreetViewGuess>(
      rows,
      orderBy: orderBy?.call(StreetViewGuess.t),
      orderByList: orderByList?.call(StreetViewGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StreetViewGuess].
  Future<StreetViewGuess> deleteRow(
    _is.DatabaseSession session,
    StreetViewGuess row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StreetViewGuess>(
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
  Future<List<StreetViewGuess>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StreetViewGuessTable> where,
    _is.OrderByBuilder<StreetViewGuessTable>? orderBy,
    _is.OrderByListBuilder<StreetViewGuessTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StreetViewGuess>(
      where: where(StreetViewGuess.t),
      orderBy: orderBy?.call(StreetViewGuess.t),
      orderByList: orderByList?.call(StreetViewGuess.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StreetViewGuessTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StreetViewGuess>(
      where: where?.call(StreetViewGuess.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StreetViewGuess] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StreetViewGuessTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StreetViewGuess>(
      where: where(StreetViewGuess.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class StreetViewGuessAttachRowRepository {
  const StreetViewGuessAttachRowRepository._();

  /// Creates a relation between the given [StreetViewGuess] and [StreetViewRound]
  /// by setting the [StreetViewGuess]'s foreign key `roundId` to refer to the [StreetViewRound].
  Future<void> round(
    _is.DatabaseSession session,
    StreetViewGuess streetViewGuess,
    _iq4395q9.StreetViewRound round, {
    _is.Transaction? transaction,
  }) async {
    if (streetViewGuess.id == null) {
      throw ArgumentError.notNull('streetViewGuess.id');
    }
    if (round.id == null) {
      throw ArgumentError.notNull('round.id');
    }

    var $streetViewGuess = streetViewGuess.copyWith(roundId: round.id);
    await session.db.updateRow<StreetViewGuess>(
      $streetViewGuess,
      columns: [StreetViewGuess.t.roundId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [StreetViewGuess] and [UserProfile]
  /// by setting the [StreetViewGuess]'s foreign key `userProfileId` to refer to the [UserProfile].
  Future<void> userProfile(
    _is.DatabaseSession session,
    StreetViewGuess streetViewGuess,
    _ir2mn8w1.UserProfile userProfile, {
    _is.Transaction? transaction,
  }) async {
    if (streetViewGuess.id == null) {
      throw ArgumentError.notNull('streetViewGuess.id');
    }
    if (userProfile.id == null) {
      throw ArgumentError.notNull('userProfile.id');
    }

    var $streetViewGuess = streetViewGuess.copyWith(
      userProfileId: userProfile.id,
    );
    await session.db.updateRow<StreetViewGuess>(
      $streetViewGuess,
      columns: [StreetViewGuess.t.userProfileId],
      transaction: transaction,
    );
  }
}
