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

/// Cached Wikipedia and Wikidata historical metadata for a HeritageSite.
abstract class HeritageEnrichment
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HeritageEnrichment._({
    this.id,
    required this.heritageSiteId,
    this.heritageSite,
    this.wikipediaTitle,
    this.wikipediaUrl,
    this.summary,
    this.wikidataId,
    this.constructionPeriod,
    this.historicalEra,
    this.architectOrBuilder,
    this.unescoDesignation,
    DateTime? fetchedAt,
  }) : fetchedAt = fetchedAt ?? DateTime.now();

  factory HeritageEnrichment({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    String? wikipediaTitle,
    String? wikipediaUrl,
    String? summary,
    String? wikidataId,
    String? constructionPeriod,
    String? historicalEra,
    String? architectOrBuilder,
    String? unescoDesignation,
    DateTime? fetchedAt,
  }) = _HeritageEnrichmentImpl;

  factory HeritageEnrichment.fromJson(Map<String, dynamic> jsonSerialization) {
    return HeritageEnrichment(
      id: jsonSerialization['id'] as int?,
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      heritageSite: jsonSerialization['heritageSite'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_imovpp2i.HeritageSite>(
              jsonSerialization['heritageSite'],
            ),
      wikipediaTitle: jsonSerialization['wikipediaTitle'] as String?,
      wikipediaUrl: jsonSerialization['wikipediaUrl'] as String?,
      summary: jsonSerialization['summary'] as String?,
      wikidataId: jsonSerialization['wikidataId'] as String?,
      constructionPeriod: jsonSerialization['constructionPeriod'] as String?,
      historicalEra: jsonSerialization['historicalEra'] as String?,
      architectOrBuilder: jsonSerialization['architectOrBuilder'] as String?,
      unescoDesignation: jsonSerialization['unescoDesignation'] as String?,
      fetchedAt: jsonSerialization['fetchedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['fetchedAt']),
    );
  }

  static final t = HeritageEnrichmentTable();

  static const db = HeritageEnrichmentRepository._();

  @override
  int? id;

  int heritageSiteId;

  _imovpp2i.HeritageSite? heritageSite;

  String? wikipediaTitle;

  String? wikipediaUrl;

  String? summary;

  String? wikidataId;

  String? constructionPeriod;

  String? historicalEra;

  String? architectOrBuilder;

  String? unescoDesignation;

  DateTime fetchedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HeritageEnrichment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HeritageEnrichment copyWith({
    int? id,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedHeritageEnrichment$heritageSite(),
    String? wikipediaTitle,
    String? wikipediaUrl,
    String? summary,
    String? wikidataId,
    String? constructionPeriod,
    String? historicalEra,
    String? architectOrBuilder,
    String? unescoDesignation,
    DateTime? fetchedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritageEnrichment',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null) 'heritageSite': heritageSite?.toJson(),
      if (wikipediaTitle != null) 'wikipediaTitle': wikipediaTitle,
      if (wikipediaUrl != null) 'wikipediaUrl': wikipediaUrl,
      if (summary != null) 'summary': summary,
      if (wikidataId != null) 'wikidataId': wikidataId,
      if (constructionPeriod != null) 'constructionPeriod': constructionPeriod,
      if (historicalEra != null) 'historicalEra': historicalEra,
      if (architectOrBuilder != null) 'architectOrBuilder': architectOrBuilder,
      if (unescoDesignation != null) 'unescoDesignation': unescoDesignation,
      'fetchedAt': fetchedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritageEnrichment',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null)
        'heritageSite': heritageSite?.toJsonForProtocol(),
      if (wikipediaTitle != null) 'wikipediaTitle': wikipediaTitle,
      if (wikipediaUrl != null) 'wikipediaUrl': wikipediaUrl,
      if (summary != null) 'summary': summary,
      if (wikidataId != null) 'wikidataId': wikidataId,
      if (constructionPeriod != null) 'constructionPeriod': constructionPeriod,
      if (historicalEra != null) 'historicalEra': historicalEra,
      if (architectOrBuilder != null) 'architectOrBuilder': architectOrBuilder,
      if (unescoDesignation != null) 'unescoDesignation': unescoDesignation,
      'fetchedAt': fetchedAt.toJson(),
    };
  }

  static HeritageEnrichmentInclude include({
    _imovpp2i.HeritageSiteInclude? heritageSite,
  }) {
    return HeritageEnrichmentInclude._(heritageSite: heritageSite);
  }

  static HeritageEnrichmentIncludeList includeList({
    _is.WhereExpressionBuilder<HeritageEnrichmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageEnrichmentTable>? orderBy,
    _is.OrderByListBuilder<HeritageEnrichmentTable>? orderByList,
    HeritageEnrichmentInclude? include,
  }) {
    return HeritageEnrichmentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HeritageEnrichment.t),
      orderByList: orderByList?.call(HeritageEnrichment.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedHeritageEnrichment$heritageSite extends _is.UndefinedSentinel
    implements _imovpp2i.HeritageSite {
  const _UndefinedHeritageEnrichment$heritageSite();
}

class _HeritageEnrichmentImpl extends HeritageEnrichment {
  _HeritageEnrichmentImpl({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    String? wikipediaTitle,
    String? wikipediaUrl,
    String? summary,
    String? wikidataId,
    String? constructionPeriod,
    String? historicalEra,
    String? architectOrBuilder,
    String? unescoDesignation,
    DateTime? fetchedAt,
  }) : super._(
         id: id,
         heritageSiteId: heritageSiteId,
         heritageSite: heritageSite,
         wikipediaTitle: wikipediaTitle,
         wikipediaUrl: wikipediaUrl,
         summary: summary,
         wikidataId: wikidataId,
         constructionPeriod: constructionPeriod,
         historicalEra: historicalEra,
         architectOrBuilder: architectOrBuilder,
         unescoDesignation: unescoDesignation,
         fetchedAt: fetchedAt,
       );

  /// Returns a shallow copy of this [HeritageEnrichment]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HeritageEnrichment copyWith({
    Object? id = _Undefined,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedHeritageEnrichment$heritageSite(),
    Object? wikipediaTitle = _Undefined,
    Object? wikipediaUrl = _Undefined,
    Object? summary = _Undefined,
    Object? wikidataId = _Undefined,
    Object? constructionPeriod = _Undefined,
    Object? historicalEra = _Undefined,
    Object? architectOrBuilder = _Undefined,
    Object? unescoDesignation = _Undefined,
    DateTime? fetchedAt,
  }) {
    return HeritageEnrichment(
      id: id is int? ? id : this.id,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      heritageSite: heritageSite is _is.UndefinedSentinel
          ? this.heritageSite?.copyWith()
          : heritageSite,
      wikipediaTitle: wikipediaTitle is String?
          ? wikipediaTitle
          : this.wikipediaTitle,
      wikipediaUrl: wikipediaUrl is String? ? wikipediaUrl : this.wikipediaUrl,
      summary: summary is String? ? summary : this.summary,
      wikidataId: wikidataId is String? ? wikidataId : this.wikidataId,
      constructionPeriod: constructionPeriod is String?
          ? constructionPeriod
          : this.constructionPeriod,
      historicalEra: historicalEra is String?
          ? historicalEra
          : this.historicalEra,
      architectOrBuilder: architectOrBuilder is String?
          ? architectOrBuilder
          : this.architectOrBuilder,
      unescoDesignation: unescoDesignation is String?
          ? unescoDesignation
          : this.unescoDesignation,
      fetchedAt: fetchedAt ?? this.fetchedAt,
    );
  }
}

class HeritageEnrichmentUpdateTable
    extends _is.UpdateTable<HeritageEnrichmentTable> {
  HeritageEnrichmentUpdateTable(super.table);

  _is.ColumnValue<int, int> heritageSiteId(int value) => _is.ColumnValue(
    table.heritageSiteId,
    value,
  );

  _is.ColumnValue<String, String> wikipediaTitle(String? value) =>
      _is.ColumnValue(
        table.wikipediaTitle,
        value,
      );

  _is.ColumnValue<String, String> wikipediaUrl(String? value) =>
      _is.ColumnValue(
        table.wikipediaUrl,
        value,
      );

  _is.ColumnValue<String, String> summary(String? value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> wikidataId(String? value) => _is.ColumnValue(
    table.wikidataId,
    value,
  );

  _is.ColumnValue<String, String> constructionPeriod(String? value) =>
      _is.ColumnValue(
        table.constructionPeriod,
        value,
      );

  _is.ColumnValue<String, String> historicalEra(String? value) =>
      _is.ColumnValue(
        table.historicalEra,
        value,
      );

  _is.ColumnValue<String, String> architectOrBuilder(String? value) =>
      _is.ColumnValue(
        table.architectOrBuilder,
        value,
      );

  _is.ColumnValue<String, String> unescoDesignation(String? value) =>
      _is.ColumnValue(
        table.unescoDesignation,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> fetchedAt(DateTime value) =>
      _is.ColumnValue(
        table.fetchedAt,
        value,
      );
}

class HeritageEnrichmentTable extends _is.Table<int?> {
  HeritageEnrichmentTable({super.tableRelation})
    : super(tableName: 'heritage_enrichments') {
    updateTable = HeritageEnrichmentUpdateTable(this);
    heritageSiteId = _is.ColumnInt(
      'heritageSiteId',
      this,
    );
    wikipediaTitle = _is.ColumnString(
      'wikipediaTitle',
      this,
    );
    wikipediaUrl = _is.ColumnString(
      'wikipediaUrl',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    wikidataId = _is.ColumnString(
      'wikidataId',
      this,
    );
    constructionPeriod = _is.ColumnString(
      'constructionPeriod',
      this,
    );
    historicalEra = _is.ColumnString(
      'historicalEra',
      this,
    );
    architectOrBuilder = _is.ColumnString(
      'architectOrBuilder',
      this,
    );
    unescoDesignation = _is.ColumnString(
      'unescoDesignation',
      this,
    );
    fetchedAt = _is.ColumnDateTime(
      'fetchedAt',
      this,
      hasDefault: true,
    );
  }

  late final HeritageEnrichmentUpdateTable updateTable;

  late final _is.ColumnInt heritageSiteId;

  _imovpp2i.HeritageSiteTable? _heritageSite;

  late final _is.ColumnString wikipediaTitle;

  late final _is.ColumnString wikipediaUrl;

  late final _is.ColumnString summary;

  late final _is.ColumnString wikidataId;

  late final _is.ColumnString constructionPeriod;

  late final _is.ColumnString historicalEra;

  late final _is.ColumnString architectOrBuilder;

  late final _is.ColumnString unescoDesignation;

  late final _is.ColumnDateTime fetchedAt;

  _imovpp2i.HeritageSiteTable get heritageSite {
    if (_heritageSite != null) return _heritageSite!;
    _heritageSite = _is.createRelationTable(
      relationFieldName: 'heritageSite',
      field: HeritageEnrichment.t.heritageSiteId,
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
    wikipediaTitle,
    wikipediaUrl,
    summary,
    wikidataId,
    constructionPeriod,
    historicalEra,
    architectOrBuilder,
    unescoDesignation,
    fetchedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'heritageSite') {
      return heritageSite;
    }
    return null;
  }
}

class HeritageEnrichmentInclude extends _is.IncludeObject {
  HeritageEnrichmentInclude._({_imovpp2i.HeritageSiteInclude? heritageSite}) {
    _heritageSite = heritageSite;
  }

  _imovpp2i.HeritageSiteInclude? _heritageSite;

  @override
  Map<String, _is.Include?> get includes => {'heritageSite': _heritageSite};

  @override
  _is.Table<int?> get table => HeritageEnrichment.t;
}

class HeritageEnrichmentIncludeList extends _is.IncludeList {
  HeritageEnrichmentIncludeList._({
    _is.WhereExpressionBuilder<HeritageEnrichmentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HeritageEnrichment.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HeritageEnrichment.t;
}

class HeritageEnrichmentRepository {
  const HeritageEnrichmentRepository._();

  final attachRow = const HeritageEnrichmentAttachRowRepository._();

  /// Returns a list of [HeritageEnrichment]s matching the given query parameters.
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
  Future<List<HeritageEnrichment>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageEnrichmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageEnrichmentTable>? orderBy,
    _is.OrderByListBuilder<HeritageEnrichmentTable>? orderByList,
    _is.Transaction? transaction,
    HeritageEnrichmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HeritageEnrichment>(
      where: where?.call(HeritageEnrichment.t),
      orderBy: orderBy?.call(HeritageEnrichment.t),
      orderByList: orderByList?.call(HeritageEnrichment.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HeritageEnrichment]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HeritageEnrichment.t`.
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
  _ida.Stream<List<HeritageEnrichment>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageEnrichmentTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageEnrichmentTable>? orderBy,
    _is.OrderByListBuilder<HeritageEnrichmentTable>? orderByList,
    HeritageEnrichmentInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HeritageEnrichment>(
      where: where?.call(HeritageEnrichment.t),
      orderBy: orderBy?.call(HeritageEnrichment.t),
      orderByList: orderByList?.call(HeritageEnrichment.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HeritageEnrichment] matching the given query parameters.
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
  Future<HeritageEnrichment?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageEnrichmentTable>? where,
    int? offset,
    _is.OrderByBuilder<HeritageEnrichmentTable>? orderBy,
    _is.OrderByListBuilder<HeritageEnrichmentTable>? orderByList,
    _is.Transaction? transaction,
    HeritageEnrichmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HeritageEnrichment>(
      where: where?.call(HeritageEnrichment.t),
      orderBy: orderBy?.call(HeritageEnrichment.t),
      orderByList: orderByList?.call(HeritageEnrichment.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HeritageEnrichment] by its [id] or null if no such row exists.
  Future<HeritageEnrichment?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    HeritageEnrichmentInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HeritageEnrichment>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HeritageEnrichment]s in the list and returns the inserted rows.
  ///
  /// The returned [HeritageEnrichment]s will have their `id` fields set.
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
  Future<List<HeritageEnrichment>> insert(
    _is.DatabaseSession session,
    List<HeritageEnrichment> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HeritageEnrichment>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HeritageEnrichment] and returns the inserted row.
  ///
  /// The returned [HeritageEnrichment] will have its `id` field set.
  Future<HeritageEnrichment> insertRow(
    _is.DatabaseSession session,
    HeritageEnrichment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HeritageEnrichment>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HeritageEnrichment]s in the list and returns the resulting rows.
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
  /// The returned [HeritageEnrichment]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageEnrichment>> upsert(
    _is.DatabaseSession session,
    List<HeritageEnrichment> rows, {
    required _is.ColumnSelections<HeritageEnrichmentTable> conflictColumns,
    _is.ColumnSelections<HeritageEnrichmentTable>? updateColumns,
    _is.WhereExpressionBuilder<HeritageEnrichmentTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HeritageEnrichment>(
      rows,
      conflictColumns: conflictColumns(HeritageEnrichment.t),
      updateColumns: updateColumns?.call(HeritageEnrichment.t),
      updateWhere: updateWhere?.call(HeritageEnrichment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HeritageEnrichment] and returns the resulting row.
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
  /// The returned [HeritageEnrichment] will have its `id` field set.
  Future<HeritageEnrichment?> upsertRow(
    _is.DatabaseSession session,
    HeritageEnrichment row, {
    required _is.ColumnSelections<HeritageEnrichmentTable> conflictColumns,
    _is.ColumnSelections<HeritageEnrichmentTable>? updateColumns,
    _is.WhereExpressionBuilder<HeritageEnrichmentTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HeritageEnrichment>(
      row,
      conflictColumns: conflictColumns(HeritageEnrichment.t),
      updateColumns: updateColumns?.call(HeritageEnrichment.t),
      updateWhere: updateWhere?.call(HeritageEnrichment.t),
      transaction: transaction,
    );
  }

  /// Updates all [HeritageEnrichment]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageEnrichment>> update(
    _is.DatabaseSession session,
    List<HeritageEnrichment> rows, {
    _is.ColumnSelections<HeritageEnrichmentTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HeritageEnrichment>(
      rows,
      columns: columns?.call(HeritageEnrichment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HeritageEnrichment]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HeritageEnrichment> updateRow(
    _is.DatabaseSession session,
    HeritageEnrichment row, {
    _is.ColumnSelections<HeritageEnrichmentTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HeritageEnrichment>(
      row,
      columns: columns?.call(HeritageEnrichment.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HeritageEnrichment] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HeritageEnrichment?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HeritageEnrichmentUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HeritageEnrichment>(
      id,
      columnValues: columnValues(HeritageEnrichment.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HeritageEnrichment]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HeritageEnrichment>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HeritageEnrichmentUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<HeritageEnrichmentTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HeritageEnrichmentTable>? orderBy,
    _is.OrderByListBuilder<HeritageEnrichmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HeritageEnrichment>(
      columnValues: columnValues(HeritageEnrichment.t.updateTable),
      where: where(HeritageEnrichment.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HeritageEnrichment.t),
      orderByList: orderByList?.call(HeritageEnrichment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HeritageEnrichment]s in the list and returns the deleted rows.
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
  Future<List<HeritageEnrichment>> delete(
    _is.DatabaseSession session,
    List<HeritageEnrichment> rows, {
    _is.OrderByBuilder<HeritageEnrichmentTable>? orderBy,
    _is.OrderByListBuilder<HeritageEnrichmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HeritageEnrichment>(
      rows,
      orderBy: orderBy?.call(HeritageEnrichment.t),
      orderByList: orderByList?.call(HeritageEnrichment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HeritageEnrichment].
  Future<HeritageEnrichment> deleteRow(
    _is.DatabaseSession session,
    HeritageEnrichment row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HeritageEnrichment>(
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
  Future<List<HeritageEnrichment>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HeritageEnrichmentTable> where,
    _is.OrderByBuilder<HeritageEnrichmentTable>? orderBy,
    _is.OrderByListBuilder<HeritageEnrichmentTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HeritageEnrichment>(
      where: where(HeritageEnrichment.t),
      orderBy: orderBy?.call(HeritageEnrichment.t),
      orderByList: orderByList?.call(HeritageEnrichment.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HeritageEnrichmentTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HeritageEnrichment>(
      where: where?.call(HeritageEnrichment.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HeritageEnrichment] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HeritageEnrichmentTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HeritageEnrichment>(
      where: where(HeritageEnrichment.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class HeritageEnrichmentAttachRowRepository {
  const HeritageEnrichmentAttachRowRepository._();

  /// Creates a relation between the given [HeritageEnrichment] and [HeritageSite]
  /// by setting the [HeritageEnrichment]'s foreign key `heritageSiteId` to refer to the [HeritageSite].
  Future<void> heritageSite(
    _is.DatabaseSession session,
    HeritageEnrichment heritageEnrichment,
    _imovpp2i.HeritageSite heritageSite, {
    _is.Transaction? transaction,
  }) async {
    if (heritageEnrichment.id == null) {
      throw ArgumentError.notNull('heritageEnrichment.id');
    }
    if (heritageSite.id == null) {
      throw ArgumentError.notNull('heritageSite.id');
    }

    var $heritageEnrichment = heritageEnrichment.copyWith(
      heritageSiteId: heritageSite.id,
    );
    await session.db.updateRow<HeritageEnrichment>(
      $heritageEnrichment,
      columns: [HeritageEnrichment.t.heritageSiteId],
      transaction: transaction,
    );
  }
}
