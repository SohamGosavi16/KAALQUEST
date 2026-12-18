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
import 'user_profile.dart' as _ir2mn8w1;

/// Aggregate player progression, XP, ranks, achievements, and site titles.
abstract class PlayerProgress
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PlayerProgress._({
    this.id,
    required this.userProfileId,
    this.userProfile,
    int? totalXp,
    int? level,
    String? rankTitle,
    this.selectedTitle,
    String? unlockedTitlesJson,
    int? sitesDiscoveredCount,
    int? challengesCompletedCount,
    int? expeditionsCompletedCount,
    String? achievementsJson,
    String? siteTitlesJson,
    this.lastActivityAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : totalXp = totalXp ?? 0,
       level = level ?? 1,
       rankTitle = rankTitle ?? 'Novice Explorer',
       unlockedTitlesJson = unlockedTitlesJson ?? '["Novice Explorer"]',
       sitesDiscoveredCount = sitesDiscoveredCount ?? 0,
       challengesCompletedCount = challengesCompletedCount ?? 0,
       expeditionsCompletedCount = expeditionsCompletedCount ?? 0,
       achievementsJson = achievementsJson ?? '[]',
       siteTitlesJson = siteTitlesJson ?? '{}',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory PlayerProgress({
    int? id,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? totalXp,
    int? level,
    String? rankTitle,
    String? selectedTitle,
    String? unlockedTitlesJson,
    int? sitesDiscoveredCount,
    int? challengesCompletedCount,
    int? expeditionsCompletedCount,
    String? achievementsJson,
    String? siteTitlesJson,
    DateTime? lastActivityAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PlayerProgressImpl;

  factory PlayerProgress.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlayerProgress(
      id: jsonSerialization['id'] as int?,
      userProfileId: jsonSerialization['userProfileId'] as int,
      userProfile: jsonSerialization['userProfile'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['userProfile'],
            ),
      totalXp: jsonSerialization['totalXp'] as int?,
      level: jsonSerialization['level'] as int?,
      rankTitle: jsonSerialization['rankTitle'] as String?,
      selectedTitle: jsonSerialization['selectedTitle'] as String?,
      unlockedTitlesJson: jsonSerialization['unlockedTitlesJson'] as String?,
      sitesDiscoveredCount: jsonSerialization['sitesDiscoveredCount'] as int?,
      challengesCompletedCount:
          jsonSerialization['challengesCompletedCount'] as int?,
      expeditionsCompletedCount:
          jsonSerialization['expeditionsCompletedCount'] as int?,
      achievementsJson: jsonSerialization['achievementsJson'] as String?,
      siteTitlesJson: jsonSerialization['siteTitlesJson'] as String?,
      lastActivityAt: jsonSerialization['lastActivityAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastActivityAt'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = PlayerProgressTable();

  static const db = PlayerProgressRepository._();

  @override
  int? id;

  int userProfileId;

  /// Owner user profile (1:1).
  _ir2mn8w1.UserProfile? userProfile;

  /// Total accumulated experience points.
  int totalXp;

  /// Current player level derived from XP.
  int level;

  /// Current rank title (e.g., Novice Explorer, Heritage Chronicler).
  String rankTitle;

  /// Active player-selected display title.
  String? selectedTitle;

  /// JSON-encoded array of unlocked title names.
  String unlockedTitlesJson;

  /// Total distinct heritage sites discovered.
  int sitesDiscoveredCount;

  /// Total approved challenges completed.
  int challengesCompletedCount;

  /// Total expeditions completed.
  int expeditionsCompletedCount;

  /// JSON-encoded array of earned achievement IDs/objects.
  String achievementsJson;

  /// JSON-encoded map of siteId to earned site-specific title.
  String siteTitlesJson;

  /// Timestamp of most recent progress activity.
  DateTime? lastActivityAt;

  /// Creation timestamp.
  DateTime createdAt;

  /// Last update timestamp.
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PlayerProgress]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PlayerProgress copyWith({
    int? id,
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedPlayerProgress$userProfile(),
    int? totalXp,
    int? level,
    String? rankTitle,
    String? selectedTitle,
    String? unlockedTitlesJson,
    int? sitesDiscoveredCount,
    int? challengesCompletedCount,
    int? expeditionsCompletedCount,
    String? achievementsJson,
    String? siteTitlesJson,
    DateTime? lastActivityAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlayerProgress',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJson(),
      'totalXp': totalXp,
      'level': level,
      'rankTitle': rankTitle,
      if (selectedTitle != null) 'selectedTitle': selectedTitle,
      'unlockedTitlesJson': unlockedTitlesJson,
      'sitesDiscoveredCount': sitesDiscoveredCount,
      'challengesCompletedCount': challengesCompletedCount,
      'expeditionsCompletedCount': expeditionsCompletedCount,
      'achievementsJson': achievementsJson,
      'siteTitlesJson': siteTitlesJson,
      if (lastActivityAt != null) 'lastActivityAt': lastActivityAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlayerProgress',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJsonForProtocol(),
      'totalXp': totalXp,
      'level': level,
      'rankTitle': rankTitle,
      if (selectedTitle != null) 'selectedTitle': selectedTitle,
      'unlockedTitlesJson': unlockedTitlesJson,
      'sitesDiscoveredCount': sitesDiscoveredCount,
      'challengesCompletedCount': challengesCompletedCount,
      'expeditionsCompletedCount': expeditionsCompletedCount,
      'achievementsJson': achievementsJson,
      'siteTitlesJson': siteTitlesJson,
      if (lastActivityAt != null) 'lastActivityAt': lastActivityAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static PlayerProgressInclude include({
    _ir2mn8w1.UserProfileInclude? userProfile,
  }) {
    return PlayerProgressInclude._(userProfile: userProfile);
  }

  static PlayerProgressIncludeList includeList({
    _is.WhereExpressionBuilder<PlayerProgressTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerProgressTable>? orderBy,
    _is.OrderByListBuilder<PlayerProgressTable>? orderByList,
    PlayerProgressInclude? include,
  }) {
    return PlayerProgressIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlayerProgress.t),
      orderByList: orderByList?.call(PlayerProgress.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedPlayerProgress$userProfile extends _is.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedPlayerProgress$userProfile();
}

class _PlayerProgressImpl extends PlayerProgress {
  _PlayerProgressImpl({
    int? id,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? totalXp,
    int? level,
    String? rankTitle,
    String? selectedTitle,
    String? unlockedTitlesJson,
    int? sitesDiscoveredCount,
    int? challengesCompletedCount,
    int? expeditionsCompletedCount,
    String? achievementsJson,
    String? siteTitlesJson,
    DateTime? lastActivityAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userProfileId: userProfileId,
         userProfile: userProfile,
         totalXp: totalXp,
         level: level,
         rankTitle: rankTitle,
         selectedTitle: selectedTitle,
         unlockedTitlesJson: unlockedTitlesJson,
         sitesDiscoveredCount: sitesDiscoveredCount,
         challengesCompletedCount: challengesCompletedCount,
         expeditionsCompletedCount: expeditionsCompletedCount,
         achievementsJson: achievementsJson,
         siteTitlesJson: siteTitlesJson,
         lastActivityAt: lastActivityAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PlayerProgress]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PlayerProgress copyWith({
    Object? id = _Undefined,
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedPlayerProgress$userProfile(),
    int? totalXp,
    int? level,
    String? rankTitle,
    Object? selectedTitle = _Undefined,
    String? unlockedTitlesJson,
    int? sitesDiscoveredCount,
    int? challengesCompletedCount,
    int? expeditionsCompletedCount,
    String? achievementsJson,
    String? siteTitlesJson,
    DateTime? lastActivityAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PlayerProgress(
      id: id is int? ? id : this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      userProfile: userProfile is _is.UndefinedSentinel
          ? this.userProfile?.copyWith()
          : userProfile,
      totalXp: totalXp ?? this.totalXp,
      level: level ?? this.level,
      rankTitle: rankTitle ?? this.rankTitle,
      selectedTitle: selectedTitle is String?
          ? selectedTitle
          : this.selectedTitle,
      unlockedTitlesJson: unlockedTitlesJson ?? this.unlockedTitlesJson,
      sitesDiscoveredCount: sitesDiscoveredCount ?? this.sitesDiscoveredCount,
      challengesCompletedCount:
          challengesCompletedCount ?? this.challengesCompletedCount,
      expeditionsCompletedCount:
          expeditionsCompletedCount ?? this.expeditionsCompletedCount,
      achievementsJson: achievementsJson ?? this.achievementsJson,
      siteTitlesJson: siteTitlesJson ?? this.siteTitlesJson,
      lastActivityAt: lastActivityAt is _is.UndefinedSentinel
          ? this.lastActivityAt
          : lastActivityAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class PlayerProgressUpdateTable extends _is.UpdateTable<PlayerProgressTable> {
  PlayerProgressUpdateTable(super.table);

  _is.ColumnValue<int, int> userProfileId(int value) => _is.ColumnValue(
    table.userProfileId,
    value,
  );

  _is.ColumnValue<int, int> totalXp(int value) => _is.ColumnValue(
    table.totalXp,
    value,
  );

  _is.ColumnValue<int, int> level(int value) => _is.ColumnValue(
    table.level,
    value,
  );

  _is.ColumnValue<String, String> rankTitle(String value) => _is.ColumnValue(
    table.rankTitle,
    value,
  );

  _is.ColumnValue<String, String> selectedTitle(String? value) =>
      _is.ColumnValue(
        table.selectedTitle,
        value,
      );

  _is.ColumnValue<String, String> unlockedTitlesJson(String value) =>
      _is.ColumnValue(
        table.unlockedTitlesJson,
        value,
      );

  _is.ColumnValue<int, int> sitesDiscoveredCount(int value) => _is.ColumnValue(
    table.sitesDiscoveredCount,
    value,
  );

  _is.ColumnValue<int, int> challengesCompletedCount(int value) =>
      _is.ColumnValue(
        table.challengesCompletedCount,
        value,
      );

  _is.ColumnValue<int, int> expeditionsCompletedCount(int value) =>
      _is.ColumnValue(
        table.expeditionsCompletedCount,
        value,
      );

  _is.ColumnValue<String, String> achievementsJson(String value) =>
      _is.ColumnValue(
        table.achievementsJson,
        value,
      );

  _is.ColumnValue<String, String> siteTitlesJson(String value) =>
      _is.ColumnValue(
        table.siteTitlesJson,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> lastActivityAt(DateTime? value) =>
      _is.ColumnValue(
        table.lastActivityAt,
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

class PlayerProgressTable extends _is.Table<int?> {
  PlayerProgressTable({super.tableRelation})
    : super(tableName: 'player_progress') {
    updateTable = PlayerProgressUpdateTable(this);
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    totalXp = _is.ColumnInt(
      'totalXp',
      this,
      hasDefault: true,
    );
    level = _is.ColumnInt(
      'level',
      this,
      hasDefault: true,
    );
    rankTitle = _is.ColumnString(
      'rankTitle',
      this,
      hasDefault: true,
    );
    selectedTitle = _is.ColumnString(
      'selectedTitle',
      this,
    );
    unlockedTitlesJson = _is.ColumnString(
      'unlockedTitlesJson',
      this,
      hasDefault: true,
    );
    sitesDiscoveredCount = _is.ColumnInt(
      'sitesDiscoveredCount',
      this,
      hasDefault: true,
    );
    challengesCompletedCount = _is.ColumnInt(
      'challengesCompletedCount',
      this,
      hasDefault: true,
    );
    expeditionsCompletedCount = _is.ColumnInt(
      'expeditionsCompletedCount',
      this,
      hasDefault: true,
    );
    achievementsJson = _is.ColumnString(
      'achievementsJson',
      this,
      hasDefault: true,
    );
    siteTitlesJson = _is.ColumnString(
      'siteTitlesJson',
      this,
      hasDefault: true,
    );
    lastActivityAt = _is.ColumnDateTime(
      'lastActivityAt',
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

  late final PlayerProgressUpdateTable updateTable;

  late final _is.ColumnInt userProfileId;

  /// Owner user profile (1:1).
  _ir2mn8w1.UserProfileTable? _userProfile;

  /// Total accumulated experience points.
  late final _is.ColumnInt totalXp;

  /// Current player level derived from XP.
  late final _is.ColumnInt level;

  /// Current rank title (e.g., Novice Explorer, Heritage Chronicler).
  late final _is.ColumnString rankTitle;

  /// Active player-selected display title.
  late final _is.ColumnString selectedTitle;

  /// JSON-encoded array of unlocked title names.
  late final _is.ColumnString unlockedTitlesJson;

  /// Total distinct heritage sites discovered.
  late final _is.ColumnInt sitesDiscoveredCount;

  /// Total approved challenges completed.
  late final _is.ColumnInt challengesCompletedCount;

  /// Total expeditions completed.
  late final _is.ColumnInt expeditionsCompletedCount;

  /// JSON-encoded array of earned achievement IDs/objects.
  late final _is.ColumnString achievementsJson;

  /// JSON-encoded map of siteId to earned site-specific title.
  late final _is.ColumnString siteTitlesJson;

  /// Timestamp of most recent progress activity.
  late final _is.ColumnDateTime lastActivityAt;

  /// Creation timestamp.
  late final _is.ColumnDateTime createdAt;

  /// Last update timestamp.
  late final _is.ColumnDateTime updatedAt;

  _ir2mn8w1.UserProfileTable get userProfile {
    if (_userProfile != null) return _userProfile!;
    _userProfile = _is.createRelationTable(
      relationFieldName: 'userProfile',
      field: PlayerProgress.t.userProfileId,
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
    userProfileId,
    totalXp,
    level,
    rankTitle,
    selectedTitle,
    unlockedTitlesJson,
    sitesDiscoveredCount,
    challengesCompletedCount,
    expeditionsCompletedCount,
    achievementsJson,
    siteTitlesJson,
    lastActivityAt,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'userProfile') {
      return userProfile;
    }
    return null;
  }
}

class PlayerProgressInclude extends _is.IncludeObject {
  PlayerProgressInclude._({_ir2mn8w1.UserProfileInclude? userProfile}) {
    _userProfile = userProfile;
  }

  _ir2mn8w1.UserProfileInclude? _userProfile;

  @override
  Map<String, _is.Include?> get includes => {'userProfile': _userProfile};

  @override
  _is.Table<int?> get table => PlayerProgress.t;
}

class PlayerProgressIncludeList extends _is.IncludeList {
  PlayerProgressIncludeList._({
    _is.WhereExpressionBuilder<PlayerProgressTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PlayerProgress.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PlayerProgress.t;
}

class PlayerProgressRepository {
  const PlayerProgressRepository._();

  final attachRow = const PlayerProgressAttachRowRepository._();

  /// Returns a list of [PlayerProgress]s matching the given query parameters.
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
  Future<List<PlayerProgress>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerProgressTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerProgressTable>? orderBy,
    _is.OrderByListBuilder<PlayerProgressTable>? orderByList,
    _is.Transaction? transaction,
    PlayerProgressInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PlayerProgress>(
      where: where?.call(PlayerProgress.t),
      orderBy: orderBy?.call(PlayerProgress.t),
      orderByList: orderByList?.call(PlayerProgress.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PlayerProgress]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PlayerProgress.t`.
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
  _ida.Stream<List<PlayerProgress>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerProgressTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerProgressTable>? orderBy,
    _is.OrderByListBuilder<PlayerProgressTable>? orderByList,
    PlayerProgressInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PlayerProgress>(
      where: where?.call(PlayerProgress.t),
      orderBy: orderBy?.call(PlayerProgress.t),
      orderByList: orderByList?.call(PlayerProgress.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PlayerProgress] matching the given query parameters.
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
  Future<PlayerProgress?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerProgressTable>? where,
    int? offset,
    _is.OrderByBuilder<PlayerProgressTable>? orderBy,
    _is.OrderByListBuilder<PlayerProgressTable>? orderByList,
    _is.Transaction? transaction,
    PlayerProgressInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PlayerProgress>(
      where: where?.call(PlayerProgress.t),
      orderBy: orderBy?.call(PlayerProgress.t),
      orderByList: orderByList?.call(PlayerProgress.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PlayerProgress] by its [id] or null if no such row exists.
  Future<PlayerProgress?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    PlayerProgressInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PlayerProgress>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PlayerProgress]s in the list and returns the inserted rows.
  ///
  /// The returned [PlayerProgress]s will have their `id` fields set.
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
  Future<List<PlayerProgress>> insert(
    _is.DatabaseSession session,
    List<PlayerProgress> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PlayerProgress>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PlayerProgress] and returns the inserted row.
  ///
  /// The returned [PlayerProgress] will have its `id` field set.
  Future<PlayerProgress> insertRow(
    _is.DatabaseSession session,
    PlayerProgress row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PlayerProgress>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PlayerProgress]s in the list and returns the resulting rows.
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
  /// The returned [PlayerProgress]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlayerProgress>> upsert(
    _is.DatabaseSession session,
    List<PlayerProgress> rows, {
    required _is.ColumnSelections<PlayerProgressTable> conflictColumns,
    _is.ColumnSelections<PlayerProgressTable>? updateColumns,
    _is.WhereExpressionBuilder<PlayerProgressTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PlayerProgress>(
      rows,
      conflictColumns: conflictColumns(PlayerProgress.t),
      updateColumns: updateColumns?.call(PlayerProgress.t),
      updateWhere: updateWhere?.call(PlayerProgress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PlayerProgress] and returns the resulting row.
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
  /// The returned [PlayerProgress] will have its `id` field set.
  Future<PlayerProgress?> upsertRow(
    _is.DatabaseSession session,
    PlayerProgress row, {
    required _is.ColumnSelections<PlayerProgressTable> conflictColumns,
    _is.ColumnSelections<PlayerProgressTable>? updateColumns,
    _is.WhereExpressionBuilder<PlayerProgressTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PlayerProgress>(
      row,
      conflictColumns: conflictColumns(PlayerProgress.t),
      updateColumns: updateColumns?.call(PlayerProgress.t),
      updateWhere: updateWhere?.call(PlayerProgress.t),
      transaction: transaction,
    );
  }

  /// Updates all [PlayerProgress]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlayerProgress>> update(
    _is.DatabaseSession session,
    List<PlayerProgress> rows, {
    _is.ColumnSelections<PlayerProgressTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PlayerProgress>(
      rows,
      columns: columns?.call(PlayerProgress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PlayerProgress]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PlayerProgress> updateRow(
    _is.DatabaseSession session,
    PlayerProgress row, {
    _is.ColumnSelections<PlayerProgressTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PlayerProgress>(
      row,
      columns: columns?.call(PlayerProgress.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PlayerProgress] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PlayerProgress?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PlayerProgressUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PlayerProgress>(
      id,
      columnValues: columnValues(PlayerProgress.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PlayerProgress]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PlayerProgress>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PlayerProgressUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PlayerProgressTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PlayerProgressTable>? orderBy,
    _is.OrderByListBuilder<PlayerProgressTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PlayerProgress>(
      columnValues: columnValues(PlayerProgress.t.updateTable),
      where: where(PlayerProgress.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PlayerProgress.t),
      orderByList: orderByList?.call(PlayerProgress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PlayerProgress]s in the list and returns the deleted rows.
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
  Future<List<PlayerProgress>> delete(
    _is.DatabaseSession session,
    List<PlayerProgress> rows, {
    _is.OrderByBuilder<PlayerProgressTable>? orderBy,
    _is.OrderByListBuilder<PlayerProgressTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PlayerProgress>(
      rows,
      orderBy: orderBy?.call(PlayerProgress.t),
      orderByList: orderByList?.call(PlayerProgress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PlayerProgress].
  Future<PlayerProgress> deleteRow(
    _is.DatabaseSession session,
    PlayerProgress row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PlayerProgress>(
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
  Future<List<PlayerProgress>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlayerProgressTable> where,
    _is.OrderByBuilder<PlayerProgressTable>? orderBy,
    _is.OrderByListBuilder<PlayerProgressTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PlayerProgress>(
      where: where(PlayerProgress.t),
      orderBy: orderBy?.call(PlayerProgress.t),
      orderByList: orderByList?.call(PlayerProgress.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PlayerProgressTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PlayerProgress>(
      where: where?.call(PlayerProgress.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PlayerProgress] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PlayerProgressTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PlayerProgress>(
      where: where(PlayerProgress.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class PlayerProgressAttachRowRepository {
  const PlayerProgressAttachRowRepository._();

  /// Creates a relation between the given [PlayerProgress] and [UserProfile]
  /// by setting the [PlayerProgress]'s foreign key `userProfileId` to refer to the [UserProfile].
  Future<void> userProfile(
    _is.DatabaseSession session,
    PlayerProgress playerProgress,
    _ir2mn8w1.UserProfile userProfile, {
    _is.Transaction? transaction,
  }) async {
    if (playerProgress.id == null) {
      throw ArgumentError.notNull('playerProgress.id');
    }
    if (userProfile.id == null) {
      throw ArgumentError.notNull('userProfile.id');
    }

    var $playerProgress = playerProgress.copyWith(
      userProfileId: userProfile.id,
    );
    await session.db.updateRow<PlayerProgress>(
      $playerProgress,
      columns: [PlayerProgress.t.userProfileId],
      transaction: transaction,
    );
  }
}
