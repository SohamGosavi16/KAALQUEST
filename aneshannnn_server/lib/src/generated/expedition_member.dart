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
import 'expedition_member_role.dart' as _iqkp3zri;
import 'user_profile.dart' as _ir2mn8w1;

/// Membership record linking a player to an expedition.
abstract class ExpeditionMember
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ExpeditionMember._({
    this.id,
    required this.expeditionId,
    this.expedition,
    required this.userProfileId,
    this.userProfile,
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
    this.leftAt,
  }) : role = role ?? _iqkp3zri.ExpeditionMemberRole.member,
       isActive = isActive ?? true,
       score = score ?? 0,
       joinedAt = joinedAt ?? DateTime.now();

  factory ExpeditionMember({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
    DateTime? leftAt,
  }) = _ExpeditionMemberImpl;

  factory ExpeditionMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpeditionMember(
      id: jsonSerialization['id'] as int?,
      expeditionId: jsonSerialization['expeditionId'] as int,
      expedition: jsonSerialization['expedition'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ik2td68k.Expedition>(
              jsonSerialization['expedition'],
            ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      userProfile: jsonSerialization['userProfile'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['userProfile'],
            ),
      role: jsonSerialization['role'] == null
          ? null
          : _iqkp3zri.ExpeditionMemberRole.fromJson(
              (jsonSerialization['role'] as String),
            ),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      score: jsonSerialization['score'] as int?,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      leftAt: jsonSerialization['leftAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['leftAt']),
    );
  }

  static final t = ExpeditionMemberTable();

  static const db = ExpeditionMemberRepository._();

  @override
  int? id;

  int expeditionId;

  /// Expedition the player joined.
  _ik2td68k.Expedition? expedition;

  int userProfileId;

  /// Player profile participating in the expedition.
  _ir2mn8w1.UserProfile? userProfile;

  /// Role inside the expedition (host or member).
  _iqkp3zri.ExpeditionMemberRole role;

  /// Whether the player is currently active in the session.
  bool isActive;

  /// Points/XP earned inside this expedition.
  int score;

  /// Timestamp when the player joined.
  DateTime joinedAt;

  /// Timestamp when the player left (if applicable).
  DateTime? leftAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ExpeditionMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ExpeditionMember copyWith({
    int? id,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionMember$expedition(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedExpeditionMember$userProfile(),
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
    DateTime? leftAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionMember',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJson(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJson(),
      'role': role.toJson(),
      'isActive': isActive,
      'score': score,
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionMember',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJsonForProtocol(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJsonForProtocol(),
      'role': role.toJson(),
      'isActive': isActive,
      'score': score,
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
    };
  }

  static ExpeditionMemberInclude include({
    _ik2td68k.ExpeditionInclude? expedition,
    _ir2mn8w1.UserProfileInclude? userProfile,
  }) {
    return ExpeditionMemberInclude._(
      expedition: expedition,
      userProfile: userProfile,
    );
  }

  static ExpeditionMemberIncludeList includeList({
    _is.WhereExpressionBuilder<ExpeditionMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionMemberTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionMemberTable>? orderByList,
    ExpeditionMemberInclude? include,
  }) {
    return ExpeditionMemberIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExpeditionMember.t),
      orderByList: orderByList?.call(ExpeditionMember.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedExpeditionMember$expedition extends _is.UndefinedSentinel
    implements _ik2td68k.Expedition {
  const _UndefinedExpeditionMember$expedition();
}

class _UndefinedExpeditionMember$userProfile extends _is.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedExpeditionMember$userProfile();
}

class _ExpeditionMemberImpl extends ExpeditionMember {
  _ExpeditionMemberImpl({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
    DateTime? leftAt,
  }) : super._(
         id: id,
         expeditionId: expeditionId,
         expedition: expedition,
         userProfileId: userProfileId,
         userProfile: userProfile,
         role: role,
         isActive: isActive,
         score: score,
         joinedAt: joinedAt,
         leftAt: leftAt,
       );

  /// Returns a shallow copy of this [ExpeditionMember]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ExpeditionMember copyWith({
    Object? id = _Undefined,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionMember$expedition(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedExpeditionMember$userProfile(),
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
    DateTime? leftAt = const _is.$UndefinedDateTime(),
  }) {
    return ExpeditionMember(
      id: id is int? ? id : this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      expedition: expedition is _is.UndefinedSentinel
          ? this.expedition?.copyWith()
          : expedition,
      userProfileId: userProfileId ?? this.userProfileId,
      userProfile: userProfile is _is.UndefinedSentinel
          ? this.userProfile?.copyWith()
          : userProfile,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      score: score ?? this.score,
      joinedAt: joinedAt ?? this.joinedAt,
      leftAt: leftAt is _is.UndefinedSentinel ? this.leftAt : leftAt,
    );
  }
}

class ExpeditionMemberUpdateTable
    extends _is.UpdateTable<ExpeditionMemberTable> {
  ExpeditionMemberUpdateTable(super.table);

  _is.ColumnValue<int, int> expeditionId(int value) => _is.ColumnValue(
    table.expeditionId,
    value,
  );

  _is.ColumnValue<int, int> userProfileId(int value) => _is.ColumnValue(
    table.userProfileId,
    value,
  );

  _is.ColumnValue<
    _iqkp3zri.ExpeditionMemberRole,
    _iqkp3zri.ExpeditionMemberRole
  >
  role(_iqkp3zri.ExpeditionMemberRole value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<int, int> score(int value) => _is.ColumnValue(
    table.score,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> joinedAt(DateTime value) =>
      _is.ColumnValue(
        table.joinedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> leftAt(DateTime? value) =>
      _is.ColumnValue(
        table.leftAt,
        value,
      );
}

class ExpeditionMemberTable extends _is.Table<int?> {
  ExpeditionMemberTable({super.tableRelation})
    : super(tableName: 'expedition_members') {
    updateTable = ExpeditionMemberUpdateTable(this);
    expeditionId = _is.ColumnInt(
      'expeditionId',
      this,
    );
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    role = _is.ColumnEnum(
      'role',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    score = _is.ColumnInt(
      'score',
      this,
      hasDefault: true,
    );
    joinedAt = _is.ColumnDateTime(
      'joinedAt',
      this,
      hasDefault: true,
    );
    leftAt = _is.ColumnDateTime(
      'leftAt',
      this,
    );
  }

  late final ExpeditionMemberUpdateTable updateTable;

  late final _is.ColumnInt expeditionId;

  /// Expedition the player joined.
  _ik2td68k.ExpeditionTable? _expedition;

  late final _is.ColumnInt userProfileId;

  /// Player profile participating in the expedition.
  _ir2mn8w1.UserProfileTable? _userProfile;

  /// Role inside the expedition (host or member).
  late final _is.ColumnEnum<_iqkp3zri.ExpeditionMemberRole> role;

  /// Whether the player is currently active in the session.
  late final _is.ColumnBool isActive;

  /// Points/XP earned inside this expedition.
  late final _is.ColumnInt score;

  /// Timestamp when the player joined.
  late final _is.ColumnDateTime joinedAt;

  /// Timestamp when the player left (if applicable).
  late final _is.ColumnDateTime leftAt;

  _ik2td68k.ExpeditionTable get expedition {
    if (_expedition != null) return _expedition!;
    _expedition = _is.createRelationTable(
      relationFieldName: 'expedition',
      field: ExpeditionMember.t.expeditionId,
      foreignField: _ik2td68k.Expedition.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ik2td68k.ExpeditionTable(tableRelation: foreignTableRelation),
    );
    return _expedition!;
  }

  _ir2mn8w1.UserProfileTable get userProfile {
    if (_userProfile != null) return _userProfile!;
    _userProfile = _is.createRelationTable(
      relationFieldName: 'userProfile',
      field: ExpeditionMember.t.userProfileId,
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
    expeditionId,
    userProfileId,
    role,
    isActive,
    score,
    joinedAt,
    leftAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'expedition') {
      return expedition;
    }
    if (relationField == 'userProfile') {
      return userProfile;
    }
    return null;
  }
}

class ExpeditionMemberInclude extends _is.IncludeObject {
  ExpeditionMemberInclude._({
    _ik2td68k.ExpeditionInclude? expedition,
    _ir2mn8w1.UserProfileInclude? userProfile,
  }) {
    _expedition = expedition;
    _userProfile = userProfile;
  }

  _ik2td68k.ExpeditionInclude? _expedition;

  _ir2mn8w1.UserProfileInclude? _userProfile;

  @override
  Map<String, _is.Include?> get includes => {
    'expedition': _expedition,
    'userProfile': _userProfile,
  };

  @override
  _is.Table<int?> get table => ExpeditionMember.t;
}

class ExpeditionMemberIncludeList extends _is.IncludeList {
  ExpeditionMemberIncludeList._({
    _is.WhereExpressionBuilder<ExpeditionMemberTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ExpeditionMember.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ExpeditionMember.t;
}

class ExpeditionMemberRepository {
  const ExpeditionMemberRepository._();

  final attachRow = const ExpeditionMemberAttachRowRepository._();

  /// Returns a list of [ExpeditionMember]s matching the given query parameters.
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
  Future<List<ExpeditionMember>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionMemberTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionMemberTable>? orderByList,
    _is.Transaction? transaction,
    ExpeditionMemberInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ExpeditionMember>(
      where: where?.call(ExpeditionMember.t),
      orderBy: orderBy?.call(ExpeditionMember.t),
      orderByList: orderByList?.call(ExpeditionMember.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ExpeditionMember]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ExpeditionMember.t`.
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
  _ida.Stream<List<ExpeditionMember>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionMemberTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionMemberTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionMemberTable>? orderByList,
    ExpeditionMemberInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ExpeditionMember>(
      where: where?.call(ExpeditionMember.t),
      orderBy: orderBy?.call(ExpeditionMember.t),
      orderByList: orderByList?.call(ExpeditionMember.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ExpeditionMember] matching the given query parameters.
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
  Future<ExpeditionMember?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionMemberTable>? where,
    int? offset,
    _is.OrderByBuilder<ExpeditionMemberTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionMemberTable>? orderByList,
    _is.Transaction? transaction,
    ExpeditionMemberInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ExpeditionMember>(
      where: where?.call(ExpeditionMember.t),
      orderBy: orderBy?.call(ExpeditionMember.t),
      orderByList: orderByList?.call(ExpeditionMember.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ExpeditionMember] by its [id] or null if no such row exists.
  Future<ExpeditionMember?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ExpeditionMemberInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ExpeditionMember>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ExpeditionMember]s in the list and returns the inserted rows.
  ///
  /// The returned [ExpeditionMember]s will have their `id` fields set.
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
  Future<List<ExpeditionMember>> insert(
    _is.DatabaseSession session,
    List<ExpeditionMember> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ExpeditionMember>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ExpeditionMember] and returns the inserted row.
  ///
  /// The returned [ExpeditionMember] will have its `id` field set.
  Future<ExpeditionMember> insertRow(
    _is.DatabaseSession session,
    ExpeditionMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ExpeditionMember>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ExpeditionMember]s in the list and returns the resulting rows.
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
  /// The returned [ExpeditionMember]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionMember>> upsert(
    _is.DatabaseSession session,
    List<ExpeditionMember> rows, {
    required _is.ColumnSelections<ExpeditionMemberTable> conflictColumns,
    _is.ColumnSelections<ExpeditionMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpeditionMemberTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ExpeditionMember>(
      rows,
      conflictColumns: conflictColumns(ExpeditionMember.t),
      updateColumns: updateColumns?.call(ExpeditionMember.t),
      updateWhere: updateWhere?.call(ExpeditionMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ExpeditionMember] and returns the resulting row.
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
  /// The returned [ExpeditionMember] will have its `id` field set.
  Future<ExpeditionMember?> upsertRow(
    _is.DatabaseSession session,
    ExpeditionMember row, {
    required _is.ColumnSelections<ExpeditionMemberTable> conflictColumns,
    _is.ColumnSelections<ExpeditionMemberTable>? updateColumns,
    _is.WhereExpressionBuilder<ExpeditionMemberTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ExpeditionMember>(
      row,
      conflictColumns: conflictColumns(ExpeditionMember.t),
      updateColumns: updateColumns?.call(ExpeditionMember.t),
      updateWhere: updateWhere?.call(ExpeditionMember.t),
      transaction: transaction,
    );
  }

  /// Updates all [ExpeditionMember]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionMember>> update(
    _is.DatabaseSession session,
    List<ExpeditionMember> rows, {
    _is.ColumnSelections<ExpeditionMemberTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ExpeditionMember>(
      rows,
      columns: columns?.call(ExpeditionMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ExpeditionMember]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ExpeditionMember> updateRow(
    _is.DatabaseSession session,
    ExpeditionMember row, {
    _is.ColumnSelections<ExpeditionMemberTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ExpeditionMember>(
      row,
      columns: columns?.call(ExpeditionMember.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExpeditionMember] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ExpeditionMember?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ExpeditionMemberUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ExpeditionMember>(
      id,
      columnValues: columnValues(ExpeditionMember.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ExpeditionMember]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ExpeditionMember>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ExpeditionMemberUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ExpeditionMemberTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ExpeditionMemberTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ExpeditionMember>(
      columnValues: columnValues(ExpeditionMember.t.updateTable),
      where: where(ExpeditionMember.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExpeditionMember.t),
      orderByList: orderByList?.call(ExpeditionMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ExpeditionMember]s in the list and returns the deleted rows.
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
  Future<List<ExpeditionMember>> delete(
    _is.DatabaseSession session,
    List<ExpeditionMember> rows, {
    _is.OrderByBuilder<ExpeditionMemberTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ExpeditionMember>(
      rows,
      orderBy: orderBy?.call(ExpeditionMember.t),
      orderByList: orderByList?.call(ExpeditionMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ExpeditionMember].
  Future<ExpeditionMember> deleteRow(
    _is.DatabaseSession session,
    ExpeditionMember row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ExpeditionMember>(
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
  Future<List<ExpeditionMember>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpeditionMemberTable> where,
    _is.OrderByBuilder<ExpeditionMemberTable>? orderBy,
    _is.OrderByListBuilder<ExpeditionMemberTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ExpeditionMember>(
      where: where(ExpeditionMember.t),
      orderBy: orderBy?.call(ExpeditionMember.t),
      orderByList: orderByList?.call(ExpeditionMember.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ExpeditionMemberTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ExpeditionMember>(
      where: where?.call(ExpeditionMember.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ExpeditionMember] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ExpeditionMemberTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ExpeditionMember>(
      where: where(ExpeditionMember.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ExpeditionMemberAttachRowRepository {
  const ExpeditionMemberAttachRowRepository._();

  /// Creates a relation between the given [ExpeditionMember] and [Expedition]
  /// by setting the [ExpeditionMember]'s foreign key `expeditionId` to refer to the [Expedition].
  Future<void> expedition(
    _is.DatabaseSession session,
    ExpeditionMember expeditionMember,
    _ik2td68k.Expedition expedition, {
    _is.Transaction? transaction,
  }) async {
    if (expeditionMember.id == null) {
      throw ArgumentError.notNull('expeditionMember.id');
    }
    if (expedition.id == null) {
      throw ArgumentError.notNull('expedition.id');
    }

    var $expeditionMember = expeditionMember.copyWith(
      expeditionId: expedition.id,
    );
    await session.db.updateRow<ExpeditionMember>(
      $expeditionMember,
      columns: [ExpeditionMember.t.expeditionId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ExpeditionMember] and [UserProfile]
  /// by setting the [ExpeditionMember]'s foreign key `userProfileId` to refer to the [UserProfile].
  Future<void> userProfile(
    _is.DatabaseSession session,
    ExpeditionMember expeditionMember,
    _ir2mn8w1.UserProfile userProfile, {
    _is.Transaction? transaction,
  }) async {
    if (expeditionMember.id == null) {
      throw ArgumentError.notNull('expeditionMember.id');
    }
    if (userProfile.id == null) {
      throw ArgumentError.notNull('userProfile.id');
    }

    var $expeditionMember = expeditionMember.copyWith(
      userProfileId: userProfile.id,
    );
    await session.db.updateRow<ExpeditionMember>(
      $expeditionMember,
      columns: [ExpeditionMember.t.userProfileId],
      transaction: transaction,
    );
  }
}
