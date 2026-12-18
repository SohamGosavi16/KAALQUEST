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
import 'verification_status.dart' as _i6gc4kpj;

/// Sourced, verifiable historical fact kept separate from AI narration.
abstract class HistoricalFact
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HistoricalFact._({
    this.id,
    required this.heritageSiteId,
    this.heritageSite,
    required this.title,
    required this.content,
    this.eraLabel,
    required this.sourceTitle,
    this.sourceAuthor,
    this.sourceUrl,
    this.sourceCitation,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    this.verifiedByUserProfileId,
    this.verifiedAt,
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : verificationStatus =
           verificationStatus ?? _i6gc4kpj.VerificationStatus.pending,
       isPublished = isPublished ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory HistoricalFact({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required String title,
    required String content,
    String? eraLabel,
    required String sourceTitle,
    String? sourceAuthor,
    String? sourceUrl,
    String? sourceCitation,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    int? verifiedByUserProfileId,
    DateTime? verifiedAt,
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _HistoricalFactImpl;

  factory HistoricalFact.fromJson(Map<String, dynamic> jsonSerialization) {
    return HistoricalFact(
      id: jsonSerialization['id'] as int?,
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      heritageSite: jsonSerialization['heritageSite'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_imovpp2i.HeritageSite>(
              jsonSerialization['heritageSite'],
            ),
      title: jsonSerialization['title'] as String,
      content: jsonSerialization['content'] as String,
      eraLabel: jsonSerialization['eraLabel'] as String?,
      sourceTitle: jsonSerialization['sourceTitle'] as String,
      sourceAuthor: jsonSerialization['sourceAuthor'] as String?,
      sourceUrl: jsonSerialization['sourceUrl'] as String?,
      sourceCitation: jsonSerialization['sourceCitation'] as String?,
      verificationStatus: jsonSerialization['verificationStatus'] == null
          ? null
          : _i6gc4kpj.VerificationStatus.fromJson(
              (jsonSerialization['verificationStatus'] as String),
            ),
      verifiedByUserProfileId:
          jsonSerialization['verifiedByUserProfileId'] as int?,
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['verifiedAt']),
      isPublished: jsonSerialization['isPublished'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isPublished']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = HistoricalFactTable();

  static const db = HistoricalFactRepository._();

  @override
  int? id;

  int heritageSiteId;

  /// Associated heritage site.
  _imovpp2i.HeritageSite? heritageSite;

  /// Short title of the historical fact.
  String title;

  /// Verified historical fact body text.
  String content;

  /// Optional era or year label for this fact.
  String? eraLabel;

  /// Mandatory source title for attribution.
  String sourceTitle;

  /// Optional source author or institution.
  String? sourceAuthor;

  /// Optional reference URL for the source.
  String? sourceUrl;

  /// Optional formal citation text (book, page, archive ref).
  String? sourceCitation;

  /// Verification workflow status.
  _i6gc4kpj.VerificationStatus verificationStatus;

  /// Optional UserProfile ID of the reviewer who verified this fact.
  int? verifiedByUserProfileId;

  /// Timestamp when the fact was verified.
  DateTime? verifiedAt;

  /// Whether this fact is approved for player display.
  bool isPublished;

  /// Creation timestamp.
  DateTime createdAt;

  /// Last update timestamp.
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HistoricalFact]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HistoricalFact copyWith({
    int? id,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedHistoricalFact$heritageSite(),
    String? title,
    String? content,
    String? eraLabel,
    String? sourceTitle,
    String? sourceAuthor,
    String? sourceUrl,
    String? sourceCitation,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    int? verifiedByUserProfileId,
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HistoricalFact',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null) 'heritageSite': heritageSite?.toJson(),
      'title': title,
      'content': content,
      if (eraLabel != null) 'eraLabel': eraLabel,
      'sourceTitle': sourceTitle,
      if (sourceAuthor != null) 'sourceAuthor': sourceAuthor,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
      if (sourceCitation != null) 'sourceCitation': sourceCitation,
      'verificationStatus': verificationStatus.toJson(),
      if (verifiedByUserProfileId != null)
        'verifiedByUserProfileId': verifiedByUserProfileId,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      'isPublished': isPublished,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HistoricalFact',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null)
        'heritageSite': heritageSite?.toJsonForProtocol(),
      'title': title,
      'content': content,
      if (eraLabel != null) 'eraLabel': eraLabel,
      'sourceTitle': sourceTitle,
      if (sourceAuthor != null) 'sourceAuthor': sourceAuthor,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
      if (sourceCitation != null) 'sourceCitation': sourceCitation,
      'verificationStatus': verificationStatus.toJson(),
      if (verifiedByUserProfileId != null)
        'verifiedByUserProfileId': verifiedByUserProfileId,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      'isPublished': isPublished,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static HistoricalFactInclude include({
    _imovpp2i.HeritageSiteInclude? heritageSite,
  }) {
    return HistoricalFactInclude._(heritageSite: heritageSite);
  }

  static HistoricalFactIncludeList includeList({
    _is.WhereExpressionBuilder<HistoricalFactTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HistoricalFactTable>? orderBy,
    _is.OrderByListBuilder<HistoricalFactTable>? orderByList,
    HistoricalFactInclude? include,
  }) {
    return HistoricalFactIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HistoricalFact.t),
      orderByList: orderByList?.call(HistoricalFact.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedHistoricalFact$heritageSite extends _is.UndefinedSentinel
    implements _imovpp2i.HeritageSite {
  const _UndefinedHistoricalFact$heritageSite();
}

class _HistoricalFactImpl extends HistoricalFact {
  _HistoricalFactImpl({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required String title,
    required String content,
    String? eraLabel,
    required String sourceTitle,
    String? sourceAuthor,
    String? sourceUrl,
    String? sourceCitation,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    int? verifiedByUserProfileId,
    DateTime? verifiedAt,
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         heritageSiteId: heritageSiteId,
         heritageSite: heritageSite,
         title: title,
         content: content,
         eraLabel: eraLabel,
         sourceTitle: sourceTitle,
         sourceAuthor: sourceAuthor,
         sourceUrl: sourceUrl,
         sourceCitation: sourceCitation,
         verificationStatus: verificationStatus,
         verifiedByUserProfileId: verifiedByUserProfileId,
         verifiedAt: verifiedAt,
         isPublished: isPublished,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [HistoricalFact]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HistoricalFact copyWith({
    Object? id = _Undefined,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedHistoricalFact$heritageSite(),
    String? title,
    String? content,
    Object? eraLabel = _Undefined,
    String? sourceTitle,
    Object? sourceAuthor = _Undefined,
    Object? sourceUrl = _Undefined,
    Object? sourceCitation = _Undefined,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    Object? verifiedByUserProfileId = _Undefined,
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HistoricalFact(
      id: id is int? ? id : this.id,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      heritageSite: heritageSite is _is.UndefinedSentinel
          ? this.heritageSite?.copyWith()
          : heritageSite,
      title: title ?? this.title,
      content: content ?? this.content,
      eraLabel: eraLabel is String? ? eraLabel : this.eraLabel,
      sourceTitle: sourceTitle ?? this.sourceTitle,
      sourceAuthor: sourceAuthor is String? ? sourceAuthor : this.sourceAuthor,
      sourceUrl: sourceUrl is String? ? sourceUrl : this.sourceUrl,
      sourceCitation: sourceCitation is String?
          ? sourceCitation
          : this.sourceCitation,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verifiedByUserProfileId: verifiedByUserProfileId is int?
          ? verifiedByUserProfileId
          : this.verifiedByUserProfileId,
      verifiedAt: verifiedAt is _is.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      isPublished: isPublished ?? this.isPublished,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class HistoricalFactUpdateTable extends _is.UpdateTable<HistoricalFactTable> {
  HistoricalFactUpdateTable(super.table);

  _is.ColumnValue<int, int> heritageSiteId(int value) => _is.ColumnValue(
    table.heritageSiteId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> content(String value) => _is.ColumnValue(
    table.content,
    value,
  );

  _is.ColumnValue<String, String> eraLabel(String? value) => _is.ColumnValue(
    table.eraLabel,
    value,
  );

  _is.ColumnValue<String, String> sourceTitle(String value) => _is.ColumnValue(
    table.sourceTitle,
    value,
  );

  _is.ColumnValue<String, String> sourceAuthor(String? value) =>
      _is.ColumnValue(
        table.sourceAuthor,
        value,
      );

  _is.ColumnValue<String, String> sourceUrl(String? value) => _is.ColumnValue(
    table.sourceUrl,
    value,
  );

  _is.ColumnValue<String, String> sourceCitation(String? value) =>
      _is.ColumnValue(
        table.sourceCitation,
        value,
      );

  _is.ColumnValue<_i6gc4kpj.VerificationStatus, _i6gc4kpj.VerificationStatus>
  verificationStatus(_i6gc4kpj.VerificationStatus value) => _is.ColumnValue(
    table.verificationStatus,
    value,
  );

  _is.ColumnValue<int, int> verifiedByUserProfileId(int? value) =>
      _is.ColumnValue(
        table.verifiedByUserProfileId,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime? value) =>
      _is.ColumnValue(
        table.verifiedAt,
        value,
      );

  _is.ColumnValue<bool, bool> isPublished(bool value) => _is.ColumnValue(
    table.isPublished,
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

class HistoricalFactTable extends _is.Table<int?> {
  HistoricalFactTable({super.tableRelation})
    : super(tableName: 'historical_facts') {
    updateTable = HistoricalFactUpdateTable(this);
    heritageSiteId = _is.ColumnInt(
      'heritageSiteId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    content = _is.ColumnString(
      'content',
      this,
    );
    eraLabel = _is.ColumnString(
      'eraLabel',
      this,
    );
    sourceTitle = _is.ColumnString(
      'sourceTitle',
      this,
    );
    sourceAuthor = _is.ColumnString(
      'sourceAuthor',
      this,
    );
    sourceUrl = _is.ColumnString(
      'sourceUrl',
      this,
    );
    sourceCitation = _is.ColumnString(
      'sourceCitation',
      this,
    );
    verificationStatus = _is.ColumnEnum(
      'verificationStatus',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    verifiedByUserProfileId = _is.ColumnInt(
      'verifiedByUserProfileId',
      this,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
    );
    isPublished = _is.ColumnBool(
      'isPublished',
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

  late final HistoricalFactUpdateTable updateTable;

  late final _is.ColumnInt heritageSiteId;

  /// Associated heritage site.
  _imovpp2i.HeritageSiteTable? _heritageSite;

  /// Short title of the historical fact.
  late final _is.ColumnString title;

  /// Verified historical fact body text.
  late final _is.ColumnString content;

  /// Optional era or year label for this fact.
  late final _is.ColumnString eraLabel;

  /// Mandatory source title for attribution.
  late final _is.ColumnString sourceTitle;

  /// Optional source author or institution.
  late final _is.ColumnString sourceAuthor;

  /// Optional reference URL for the source.
  late final _is.ColumnString sourceUrl;

  /// Optional formal citation text (book, page, archive ref).
  late final _is.ColumnString sourceCitation;

  /// Verification workflow status.
  late final _is.ColumnEnum<_i6gc4kpj.VerificationStatus> verificationStatus;

  /// Optional UserProfile ID of the reviewer who verified this fact.
  late final _is.ColumnInt verifiedByUserProfileId;

  /// Timestamp when the fact was verified.
  late final _is.ColumnDateTime verifiedAt;

  /// Whether this fact is approved for player display.
  late final _is.ColumnBool isPublished;

  /// Creation timestamp.
  late final _is.ColumnDateTime createdAt;

  /// Last update timestamp.
  late final _is.ColumnDateTime updatedAt;

  _imovpp2i.HeritageSiteTable get heritageSite {
    if (_heritageSite != null) return _heritageSite!;
    _heritageSite = _is.createRelationTable(
      relationFieldName: 'heritageSite',
      field: HistoricalFact.t.heritageSiteId,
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
    title,
    content,
    eraLabel,
    sourceTitle,
    sourceAuthor,
    sourceUrl,
    sourceCitation,
    verificationStatus,
    verifiedByUserProfileId,
    verifiedAt,
    isPublished,
    createdAt,
    updatedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'heritageSite') {
      return heritageSite;
    }
    return null;
  }
}

class HistoricalFactInclude extends _is.IncludeObject {
  HistoricalFactInclude._({_imovpp2i.HeritageSiteInclude? heritageSite}) {
    _heritageSite = heritageSite;
  }

  _imovpp2i.HeritageSiteInclude? _heritageSite;

  @override
  Map<String, _is.Include?> get includes => {'heritageSite': _heritageSite};

  @override
  _is.Table<int?> get table => HistoricalFact.t;
}

class HistoricalFactIncludeList extends _is.IncludeList {
  HistoricalFactIncludeList._({
    _is.WhereExpressionBuilder<HistoricalFactTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HistoricalFact.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HistoricalFact.t;
}

class HistoricalFactRepository {
  const HistoricalFactRepository._();

  final attachRow = const HistoricalFactAttachRowRepository._();

  /// Returns a list of [HistoricalFact]s matching the given query parameters.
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
  Future<List<HistoricalFact>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HistoricalFactTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HistoricalFactTable>? orderBy,
    _is.OrderByListBuilder<HistoricalFactTable>? orderByList,
    _is.Transaction? transaction,
    HistoricalFactInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HistoricalFact>(
      where: where?.call(HistoricalFact.t),
      orderBy: orderBy?.call(HistoricalFact.t),
      orderByList: orderByList?.call(HistoricalFact.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HistoricalFact]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HistoricalFact.t`.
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
  _ida.Stream<List<HistoricalFact>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HistoricalFactTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HistoricalFactTable>? orderBy,
    _is.OrderByListBuilder<HistoricalFactTable>? orderByList,
    HistoricalFactInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HistoricalFact>(
      where: where?.call(HistoricalFact.t),
      orderBy: orderBy?.call(HistoricalFact.t),
      orderByList: orderByList?.call(HistoricalFact.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HistoricalFact] matching the given query parameters.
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
  Future<HistoricalFact?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HistoricalFactTable>? where,
    int? offset,
    _is.OrderByBuilder<HistoricalFactTable>? orderBy,
    _is.OrderByListBuilder<HistoricalFactTable>? orderByList,
    _is.Transaction? transaction,
    HistoricalFactInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HistoricalFact>(
      where: where?.call(HistoricalFact.t),
      orderBy: orderBy?.call(HistoricalFact.t),
      orderByList: orderByList?.call(HistoricalFact.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HistoricalFact] by its [id] or null if no such row exists.
  Future<HistoricalFact?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    HistoricalFactInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HistoricalFact>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HistoricalFact]s in the list and returns the inserted rows.
  ///
  /// The returned [HistoricalFact]s will have their `id` fields set.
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
  Future<List<HistoricalFact>> insert(
    _is.DatabaseSession session,
    List<HistoricalFact> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HistoricalFact>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HistoricalFact] and returns the inserted row.
  ///
  /// The returned [HistoricalFact] will have its `id` field set.
  Future<HistoricalFact> insertRow(
    _is.DatabaseSession session,
    HistoricalFact row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HistoricalFact>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HistoricalFact]s in the list and returns the resulting rows.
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
  /// The returned [HistoricalFact]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HistoricalFact>> upsert(
    _is.DatabaseSession session,
    List<HistoricalFact> rows, {
    required _is.ColumnSelections<HistoricalFactTable> conflictColumns,
    _is.ColumnSelections<HistoricalFactTable>? updateColumns,
    _is.WhereExpressionBuilder<HistoricalFactTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HistoricalFact>(
      rows,
      conflictColumns: conflictColumns(HistoricalFact.t),
      updateColumns: updateColumns?.call(HistoricalFact.t),
      updateWhere: updateWhere?.call(HistoricalFact.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HistoricalFact] and returns the resulting row.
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
  /// The returned [HistoricalFact] will have its `id` field set.
  Future<HistoricalFact?> upsertRow(
    _is.DatabaseSession session,
    HistoricalFact row, {
    required _is.ColumnSelections<HistoricalFactTable> conflictColumns,
    _is.ColumnSelections<HistoricalFactTable>? updateColumns,
    _is.WhereExpressionBuilder<HistoricalFactTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HistoricalFact>(
      row,
      conflictColumns: conflictColumns(HistoricalFact.t),
      updateColumns: updateColumns?.call(HistoricalFact.t),
      updateWhere: updateWhere?.call(HistoricalFact.t),
      transaction: transaction,
    );
  }

  /// Updates all [HistoricalFact]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HistoricalFact>> update(
    _is.DatabaseSession session,
    List<HistoricalFact> rows, {
    _is.ColumnSelections<HistoricalFactTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HistoricalFact>(
      rows,
      columns: columns?.call(HistoricalFact.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HistoricalFact]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HistoricalFact> updateRow(
    _is.DatabaseSession session,
    HistoricalFact row, {
    _is.ColumnSelections<HistoricalFactTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HistoricalFact>(
      row,
      columns: columns?.call(HistoricalFact.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HistoricalFact] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HistoricalFact?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HistoricalFactUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HistoricalFact>(
      id,
      columnValues: columnValues(HistoricalFact.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HistoricalFact]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HistoricalFact>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HistoricalFactUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HistoricalFactTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HistoricalFactTable>? orderBy,
    _is.OrderByListBuilder<HistoricalFactTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HistoricalFact>(
      columnValues: columnValues(HistoricalFact.t.updateTable),
      where: where(HistoricalFact.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HistoricalFact.t),
      orderByList: orderByList?.call(HistoricalFact.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HistoricalFact]s in the list and returns the deleted rows.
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
  Future<List<HistoricalFact>> delete(
    _is.DatabaseSession session,
    List<HistoricalFact> rows, {
    _is.OrderByBuilder<HistoricalFactTable>? orderBy,
    _is.OrderByListBuilder<HistoricalFactTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HistoricalFact>(
      rows,
      orderBy: orderBy?.call(HistoricalFact.t),
      orderByList: orderByList?.call(HistoricalFact.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HistoricalFact].
  Future<HistoricalFact> deleteRow(
    _is.DatabaseSession session,
    HistoricalFact row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HistoricalFact>(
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
  Future<List<HistoricalFact>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HistoricalFactTable> where,
    _is.OrderByBuilder<HistoricalFactTable>? orderBy,
    _is.OrderByListBuilder<HistoricalFactTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HistoricalFact>(
      where: where(HistoricalFact.t),
      orderBy: orderBy?.call(HistoricalFact.t),
      orderByList: orderByList?.call(HistoricalFact.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HistoricalFactTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HistoricalFact>(
      where: where?.call(HistoricalFact.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HistoricalFact] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HistoricalFactTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HistoricalFact>(
      where: where(HistoricalFact.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class HistoricalFactAttachRowRepository {
  const HistoricalFactAttachRowRepository._();

  /// Creates a relation between the given [HistoricalFact] and [HeritageSite]
  /// by setting the [HistoricalFact]'s foreign key `heritageSiteId` to refer to the [HeritageSite].
  Future<void> heritageSite(
    _is.DatabaseSession session,
    HistoricalFact historicalFact,
    _imovpp2i.HeritageSite heritageSite, {
    _is.Transaction? transaction,
  }) async {
    if (historicalFact.id == null) {
      throw ArgumentError.notNull('historicalFact.id');
    }
    if (heritageSite.id == null) {
      throw ArgumentError.notNull('heritageSite.id');
    }

    var $historicalFact = historicalFact.copyWith(
      heritageSiteId: heritageSite.id,
    );
    await session.db.updateRow<HistoricalFact>(
      $historicalFact,
      columns: [HistoricalFact.t.heritageSiteId],
      transaction: transaction,
    );
  }
}
