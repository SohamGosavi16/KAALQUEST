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
import 'challenge_type.dart' as _ige9e9ad;
import 'heritage_site.dart' as _imovpp2i;

/// A photo, quiz, riddle, or GPS challenge tied to a heritage site.
abstract class Challenge
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Challenge._({
    this.id,
    required this.heritageSiteId,
    this.heritageSite,
    required this.title,
    required this.prompt,
    required this.type,
    int? difficulty,
    int? xpReward,
    this.hint,
    this.expectedAnswer,
    this.optionsJson,
    this.targetLatitude,
    this.targetLongitude,
    this.targetRadiusMeters,
    this.referenceImageStoragePath,
    this.referenceImageUrl,
    this.explanation,
    this.sourceAttribution,
    this.mode,
    this.challengeSubtype,
    bool? isActive,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : difficulty = difficulty ?? 1,
       xpReward = xpReward ?? 50,
       isActive = isActive ?? true,
       orderIndex = orderIndex ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Challenge({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required String title,
    required String prompt,
    required _ige9e9ad.ChallengeType type,
    int? difficulty,
    int? xpReward,
    String? hint,
    String? expectedAnswer,
    String? optionsJson,
    double? targetLatitude,
    double? targetLongitude,
    double? targetRadiusMeters,
    String? referenceImageStoragePath,
    String? referenceImageUrl,
    String? explanation,
    String? sourceAttribution,
    String? mode,
    String? challengeSubtype,
    bool? isActive,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ChallengeImpl;

  factory Challenge.fromJson(Map<String, dynamic> jsonSerialization) {
    return Challenge(
      id: jsonSerialization['id'] as int?,
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      heritageSite: jsonSerialization['heritageSite'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_imovpp2i.HeritageSite>(
              jsonSerialization['heritageSite'],
            ),
      title: jsonSerialization['title'] as String,
      prompt: jsonSerialization['prompt'] as String,
      type: _ige9e9ad.ChallengeType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      difficulty: jsonSerialization['difficulty'] as int?,
      xpReward: jsonSerialization['xpReward'] as int?,
      hint: jsonSerialization['hint'] as String?,
      expectedAnswer: jsonSerialization['expectedAnswer'] as String?,
      optionsJson: jsonSerialization['optionsJson'] as String?,
      targetLatitude: (jsonSerialization['targetLatitude'] as num?)?.toDouble(),
      targetLongitude: (jsonSerialization['targetLongitude'] as num?)
          ?.toDouble(),
      targetRadiusMeters: (jsonSerialization['targetRadiusMeters'] as num?)
          ?.toDouble(),
      referenceImageStoragePath:
          jsonSerialization['referenceImageStoragePath'] as String?,
      referenceImageUrl: jsonSerialization['referenceImageUrl'] as String?,
      explanation: jsonSerialization['explanation'] as String?,
      sourceAttribution: jsonSerialization['sourceAttribution'] as String?,
      mode: jsonSerialization['mode'] as String?,
      challengeSubtype: jsonSerialization['challengeSubtype'] as String?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      orderIndex: jsonSerialization['orderIndex'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = ChallengeTable();

  static const db = ChallengeRepository._();

  @override
  int? id;

  int heritageSiteId;

  /// Heritage site this challenge belongs to.
  _imovpp2i.HeritageSite? heritageSite;

  /// Short display title of the challenge.
  String title;

  /// Prompt or instructions shown to players.
  String prompt;

  /// Mission type (photo, quiz, riddle, or gps).
  _ige9e9ad.ChallengeType type;

  /// Difficulty rating (e.g., 1 to 5).
  int difficulty;

  /// XP awarded upon approved completion.
  int xpReward;

  /// Optional hint text.
  String? hint;

  /// Expected answer for quiz/riddle challenges.
  String? expectedAnswer;

  /// JSON-encoded array of answer options for quiz challenges.
  String? optionsJson;

  /// Optional target latitude for GPS challenges.
  double? targetLatitude;

  /// Optional target longitude for GPS challenges.
  double? targetLongitude;

  /// Optional target radius in meters for GPS challenges.
  double? targetRadiusMeters;

  /// Optional object storage reference for a reference image.
  String? referenceImageStoragePath;

  /// Optional remote image URL (e.g., Wikimedia/UNESCO) for observation challenges.
  String? referenceImageUrl;

  /// Educational explanation revealed after submitting an answer.
  String? explanation;

  /// Source attribution for historical/factual verification.
  String? sourceAttribution;

  /// Gameplay mode scope: 'shared', 'individual_only', or 'expedition_only'.
  String? mode;

  /// Fine-grained subtype: 'multiple_choice', 'true_false', 'image_identification', 'riddle', 'mystery', 'architecture', 'observation', 'rapid_fire', 'team_knowledge'.
  String? challengeSubtype;

  /// Whether this challenge is active.
  bool isActive;

  /// Display order index within the heritage site.
  int orderIndex;

  /// Creation timestamp.
  DateTime createdAt;

  /// Last update timestamp.
  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Challenge]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Challenge copyWith({
    int? id,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedChallenge$heritageSite(),
    String? title,
    String? prompt,
    _ige9e9ad.ChallengeType? type,
    int? difficulty,
    int? xpReward,
    String? hint,
    String? expectedAnswer,
    String? optionsJson,
    double? targetLatitude,
    double? targetLongitude,
    double? targetRadiusMeters,
    String? referenceImageStoragePath,
    String? referenceImageUrl,
    String? explanation,
    String? sourceAttribution,
    String? mode,
    String? challengeSubtype,
    bool? isActive,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Challenge',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null) 'heritageSite': heritageSite?.toJson(),
      'title': title,
      'prompt': prompt,
      'type': type.toJson(),
      'difficulty': difficulty,
      'xpReward': xpReward,
      if (hint != null) 'hint': hint,
      if (expectedAnswer != null) 'expectedAnswer': expectedAnswer,
      if (optionsJson != null) 'optionsJson': optionsJson,
      if (targetLatitude != null) 'targetLatitude': targetLatitude,
      if (targetLongitude != null) 'targetLongitude': targetLongitude,
      if (targetRadiusMeters != null) 'targetRadiusMeters': targetRadiusMeters,
      if (referenceImageStoragePath != null)
        'referenceImageStoragePath': referenceImageStoragePath,
      if (referenceImageUrl != null) 'referenceImageUrl': referenceImageUrl,
      if (explanation != null) 'explanation': explanation,
      if (sourceAttribution != null) 'sourceAttribution': sourceAttribution,
      if (mode != null) 'mode': mode,
      if (challengeSubtype != null) 'challengeSubtype': challengeSubtype,
      'isActive': isActive,
      'orderIndex': orderIndex,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Challenge',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null)
        'heritageSite': heritageSite?.toJsonForProtocol(),
      'title': title,
      'prompt': prompt,
      'type': type.toJson(),
      'difficulty': difficulty,
      'xpReward': xpReward,
      if (hint != null) 'hint': hint,
      if (expectedAnswer != null) 'expectedAnswer': expectedAnswer,
      if (optionsJson != null) 'optionsJson': optionsJson,
      if (targetLatitude != null) 'targetLatitude': targetLatitude,
      if (targetLongitude != null) 'targetLongitude': targetLongitude,
      if (targetRadiusMeters != null) 'targetRadiusMeters': targetRadiusMeters,
      if (referenceImageStoragePath != null)
        'referenceImageStoragePath': referenceImageStoragePath,
      if (referenceImageUrl != null) 'referenceImageUrl': referenceImageUrl,
      if (explanation != null) 'explanation': explanation,
      if (sourceAttribution != null) 'sourceAttribution': sourceAttribution,
      if (mode != null) 'mode': mode,
      if (challengeSubtype != null) 'challengeSubtype': challengeSubtype,
      'isActive': isActive,
      'orderIndex': orderIndex,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static ChallengeInclude include({
    _imovpp2i.HeritageSiteInclude? heritageSite,
  }) {
    return ChallengeInclude._(heritageSite: heritageSite);
  }

  static ChallengeIncludeList includeList({
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    ChallengeInclude? include,
  }) {
    return ChallengeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedChallenge$heritageSite extends _is.UndefinedSentinel
    implements _imovpp2i.HeritageSite {
  const _UndefinedChallenge$heritageSite();
}

class _ChallengeImpl extends Challenge {
  _ChallengeImpl({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required String title,
    required String prompt,
    required _ige9e9ad.ChallengeType type,
    int? difficulty,
    int? xpReward,
    String? hint,
    String? expectedAnswer,
    String? optionsJson,
    double? targetLatitude,
    double? targetLongitude,
    double? targetRadiusMeters,
    String? referenceImageStoragePath,
    String? referenceImageUrl,
    String? explanation,
    String? sourceAttribution,
    String? mode,
    String? challengeSubtype,
    bool? isActive,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         heritageSiteId: heritageSiteId,
         heritageSite: heritageSite,
         title: title,
         prompt: prompt,
         type: type,
         difficulty: difficulty,
         xpReward: xpReward,
         hint: hint,
         expectedAnswer: expectedAnswer,
         optionsJson: optionsJson,
         targetLatitude: targetLatitude,
         targetLongitude: targetLongitude,
         targetRadiusMeters: targetRadiusMeters,
         referenceImageStoragePath: referenceImageStoragePath,
         referenceImageUrl: referenceImageUrl,
         explanation: explanation,
         sourceAttribution: sourceAttribution,
         mode: mode,
         challengeSubtype: challengeSubtype,
         isActive: isActive,
         orderIndex: orderIndex,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Challenge]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Challenge copyWith({
    Object? id = _Undefined,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedChallenge$heritageSite(),
    String? title,
    String? prompt,
    _ige9e9ad.ChallengeType? type,
    int? difficulty,
    int? xpReward,
    Object? hint = _Undefined,
    Object? expectedAnswer = _Undefined,
    Object? optionsJson = _Undefined,
    Object? targetLatitude = _Undefined,
    Object? targetLongitude = _Undefined,
    Object? targetRadiusMeters = _Undefined,
    Object? referenceImageStoragePath = _Undefined,
    Object? referenceImageUrl = _Undefined,
    Object? explanation = _Undefined,
    Object? sourceAttribution = _Undefined,
    Object? mode = _Undefined,
    Object? challengeSubtype = _Undefined,
    bool? isActive,
    int? orderIndex,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Challenge(
      id: id is int? ? id : this.id,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      heritageSite: heritageSite is _is.UndefinedSentinel
          ? this.heritageSite?.copyWith()
          : heritageSite,
      title: title ?? this.title,
      prompt: prompt ?? this.prompt,
      type: type ?? this.type,
      difficulty: difficulty ?? this.difficulty,
      xpReward: xpReward ?? this.xpReward,
      hint: hint is String? ? hint : this.hint,
      expectedAnswer: expectedAnswer is String?
          ? expectedAnswer
          : this.expectedAnswer,
      optionsJson: optionsJson is String? ? optionsJson : this.optionsJson,
      targetLatitude: targetLatitude is double?
          ? targetLatitude
          : this.targetLatitude,
      targetLongitude: targetLongitude is double?
          ? targetLongitude
          : this.targetLongitude,
      targetRadiusMeters: targetRadiusMeters is double?
          ? targetRadiusMeters
          : this.targetRadiusMeters,
      referenceImageStoragePath: referenceImageStoragePath is String?
          ? referenceImageStoragePath
          : this.referenceImageStoragePath,
      referenceImageUrl: referenceImageUrl is String?
          ? referenceImageUrl
          : this.referenceImageUrl,
      explanation: explanation is String? ? explanation : this.explanation,
      sourceAttribution: sourceAttribution is String?
          ? sourceAttribution
          : this.sourceAttribution,
      mode: mode is String? ? mode : this.mode,
      challengeSubtype: challengeSubtype is String?
          ? challengeSubtype
          : this.challengeSubtype,
      isActive: isActive ?? this.isActive,
      orderIndex: orderIndex ?? this.orderIndex,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class ChallengeUpdateTable extends _is.UpdateTable<ChallengeTable> {
  ChallengeUpdateTable(super.table);

  _is.ColumnValue<int, int> heritageSiteId(int value) => _is.ColumnValue(
    table.heritageSiteId,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> prompt(String value) => _is.ColumnValue(
    table.prompt,
    value,
  );

  _is.ColumnValue<_ige9e9ad.ChallengeType, _ige9e9ad.ChallengeType> type(
    _ige9e9ad.ChallengeType value,
  ) => _is.ColumnValue(
    table.type,
    value,
  );

  _is.ColumnValue<int, int> difficulty(int value) => _is.ColumnValue(
    table.difficulty,
    value,
  );

  _is.ColumnValue<int, int> xpReward(int value) => _is.ColumnValue(
    table.xpReward,
    value,
  );

  _is.ColumnValue<String, String> hint(String? value) => _is.ColumnValue(
    table.hint,
    value,
  );

  _is.ColumnValue<String, String> expectedAnswer(String? value) =>
      _is.ColumnValue(
        table.expectedAnswer,
        value,
      );

  _is.ColumnValue<String, String> optionsJson(String? value) => _is.ColumnValue(
    table.optionsJson,
    value,
  );

  _is.ColumnValue<double, double> targetLatitude(double? value) =>
      _is.ColumnValue(
        table.targetLatitude,
        value,
      );

  _is.ColumnValue<double, double> targetLongitude(double? value) =>
      _is.ColumnValue(
        table.targetLongitude,
        value,
      );

  _is.ColumnValue<double, double> targetRadiusMeters(double? value) =>
      _is.ColumnValue(
        table.targetRadiusMeters,
        value,
      );

  _is.ColumnValue<String, String> referenceImageStoragePath(String? value) =>
      _is.ColumnValue(
        table.referenceImageStoragePath,
        value,
      );

  _is.ColumnValue<String, String> referenceImageUrl(String? value) =>
      _is.ColumnValue(
        table.referenceImageUrl,
        value,
      );

  _is.ColumnValue<String, String> explanation(String? value) => _is.ColumnValue(
    table.explanation,
    value,
  );

  _is.ColumnValue<String, String> sourceAttribution(String? value) =>
      _is.ColumnValue(
        table.sourceAttribution,
        value,
      );

  _is.ColumnValue<String, String> mode(String? value) => _is.ColumnValue(
    table.mode,
    value,
  );

  _is.ColumnValue<String, String> challengeSubtype(String? value) =>
      _is.ColumnValue(
        table.challengeSubtype,
        value,
      );

  _is.ColumnValue<bool, bool> isActive(bool value) => _is.ColumnValue(
    table.isActive,
    value,
  );

  _is.ColumnValue<int, int> orderIndex(int value) => _is.ColumnValue(
    table.orderIndex,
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

class ChallengeTable extends _is.Table<int?> {
  ChallengeTable({super.tableRelation}) : super(tableName: 'challenges') {
    updateTable = ChallengeUpdateTable(this);
    heritageSiteId = _is.ColumnInt(
      'heritageSiteId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    prompt = _is.ColumnString(
      'prompt',
      this,
    );
    type = _is.ColumnEnum(
      'type',
      this,
      _is.EnumSerialization.byName,
    );
    difficulty = _is.ColumnInt(
      'difficulty',
      this,
      hasDefault: true,
    );
    xpReward = _is.ColumnInt(
      'xpReward',
      this,
      hasDefault: true,
    );
    hint = _is.ColumnString(
      'hint',
      this,
    );
    expectedAnswer = _is.ColumnString(
      'expectedAnswer',
      this,
    );
    optionsJson = _is.ColumnString(
      'optionsJson',
      this,
    );
    targetLatitude = _is.ColumnDouble(
      'targetLatitude',
      this,
    );
    targetLongitude = _is.ColumnDouble(
      'targetLongitude',
      this,
    );
    targetRadiusMeters = _is.ColumnDouble(
      'targetRadiusMeters',
      this,
    );
    referenceImageStoragePath = _is.ColumnString(
      'referenceImageStoragePath',
      this,
    );
    referenceImageUrl = _is.ColumnString(
      'referenceImageUrl',
      this,
    );
    explanation = _is.ColumnString(
      'explanation',
      this,
    );
    sourceAttribution = _is.ColumnString(
      'sourceAttribution',
      this,
    );
    mode = _is.ColumnString(
      'mode',
      this,
    );
    challengeSubtype = _is.ColumnString(
      'challengeSubtype',
      this,
    );
    isActive = _is.ColumnBool(
      'isActive',
      this,
      hasDefault: true,
    );
    orderIndex = _is.ColumnInt(
      'orderIndex',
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

  late final ChallengeUpdateTable updateTable;

  late final _is.ColumnInt heritageSiteId;

  /// Heritage site this challenge belongs to.
  _imovpp2i.HeritageSiteTable? _heritageSite;

  /// Short display title of the challenge.
  late final _is.ColumnString title;

  /// Prompt or instructions shown to players.
  late final _is.ColumnString prompt;

  /// Mission type (photo, quiz, riddle, or gps).
  late final _is.ColumnEnum<_ige9e9ad.ChallengeType> type;

  /// Difficulty rating (e.g., 1 to 5).
  late final _is.ColumnInt difficulty;

  /// XP awarded upon approved completion.
  late final _is.ColumnInt xpReward;

  /// Optional hint text.
  late final _is.ColumnString hint;

  /// Expected answer for quiz/riddle challenges.
  late final _is.ColumnString expectedAnswer;

  /// JSON-encoded array of answer options for quiz challenges.
  late final _is.ColumnString optionsJson;

  /// Optional target latitude for GPS challenges.
  late final _is.ColumnDouble targetLatitude;

  /// Optional target longitude for GPS challenges.
  late final _is.ColumnDouble targetLongitude;

  /// Optional target radius in meters for GPS challenges.
  late final _is.ColumnDouble targetRadiusMeters;

  /// Optional object storage reference for a reference image.
  late final _is.ColumnString referenceImageStoragePath;

  /// Optional remote image URL (e.g., Wikimedia/UNESCO) for observation challenges.
  late final _is.ColumnString referenceImageUrl;

  /// Educational explanation revealed after submitting an answer.
  late final _is.ColumnString explanation;

  /// Source attribution for historical/factual verification.
  late final _is.ColumnString sourceAttribution;

  /// Gameplay mode scope: 'shared', 'individual_only', or 'expedition_only'.
  late final _is.ColumnString mode;

  /// Fine-grained subtype: 'multiple_choice', 'true_false', 'image_identification', 'riddle', 'mystery', 'architecture', 'observation', 'rapid_fire', 'team_knowledge'.
  late final _is.ColumnString challengeSubtype;

  /// Whether this challenge is active.
  late final _is.ColumnBool isActive;

  /// Display order index within the heritage site.
  late final _is.ColumnInt orderIndex;

  /// Creation timestamp.
  late final _is.ColumnDateTime createdAt;

  /// Last update timestamp.
  late final _is.ColumnDateTime updatedAt;

  _imovpp2i.HeritageSiteTable get heritageSite {
    if (_heritageSite != null) return _heritageSite!;
    _heritageSite = _is.createRelationTable(
      relationFieldName: 'heritageSite',
      field: Challenge.t.heritageSiteId,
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
    prompt,
    type,
    difficulty,
    xpReward,
    hint,
    expectedAnswer,
    optionsJson,
    targetLatitude,
    targetLongitude,
    targetRadiusMeters,
    referenceImageStoragePath,
    referenceImageUrl,
    explanation,
    sourceAttribution,
    mode,
    challengeSubtype,
    isActive,
    orderIndex,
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

class ChallengeInclude extends _is.IncludeObject {
  ChallengeInclude._({_imovpp2i.HeritageSiteInclude? heritageSite}) {
    _heritageSite = heritageSite;
  }

  _imovpp2i.HeritageSiteInclude? _heritageSite;

  @override
  Map<String, _is.Include?> get includes => {'heritageSite': _heritageSite};

  @override
  _is.Table<int?> get table => Challenge.t;
}

class ChallengeIncludeList extends _is.IncludeList {
  ChallengeIncludeList._({
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Challenge.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Challenge.t;
}

class ChallengeRepository {
  const ChallengeRepository._();

  final attachRow = const ChallengeAttachRowRepository._();

  /// Returns a list of [Challenge]s matching the given query parameters.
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
  Future<List<Challenge>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    _is.Transaction? transaction,
    ChallengeInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Challenge>(
      where: where?.call(Challenge.t),
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Challenge]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Challenge.t`.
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
  _ida.Stream<List<Challenge>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    ChallengeInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Challenge>(
      where: where?.call(Challenge.t),
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Challenge] matching the given query parameters.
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
  Future<Challenge?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    int? offset,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    _is.Transaction? transaction,
    ChallengeInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Challenge>(
      where: where?.call(Challenge.t),
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Challenge] by its [id] or null if no such row exists.
  Future<Challenge?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ChallengeInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Challenge>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Challenge]s in the list and returns the inserted rows.
  ///
  /// The returned [Challenge]s will have their `id` fields set.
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
  Future<List<Challenge>> insert(
    _is.DatabaseSession session,
    List<Challenge> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Challenge>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Challenge] and returns the inserted row.
  ///
  /// The returned [Challenge] will have its `id` field set.
  Future<Challenge> insertRow(
    _is.DatabaseSession session,
    Challenge row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Challenge>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Challenge]s in the list and returns the resulting rows.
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
  /// The returned [Challenge]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Challenge>> upsert(
    _is.DatabaseSession session,
    List<Challenge> rows, {
    required _is.ColumnSelections<ChallengeTable> conflictColumns,
    _is.ColumnSelections<ChallengeTable>? updateColumns,
    _is.WhereExpressionBuilder<ChallengeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Challenge>(
      rows,
      conflictColumns: conflictColumns(Challenge.t),
      updateColumns: updateColumns?.call(Challenge.t),
      updateWhere: updateWhere?.call(Challenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Challenge] and returns the resulting row.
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
  /// The returned [Challenge] will have its `id` field set.
  Future<Challenge?> upsertRow(
    _is.DatabaseSession session,
    Challenge row, {
    required _is.ColumnSelections<ChallengeTable> conflictColumns,
    _is.ColumnSelections<ChallengeTable>? updateColumns,
    _is.WhereExpressionBuilder<ChallengeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Challenge>(
      row,
      conflictColumns: conflictColumns(Challenge.t),
      updateColumns: updateColumns?.call(Challenge.t),
      updateWhere: updateWhere?.call(Challenge.t),
      transaction: transaction,
    );
  }

  /// Updates all [Challenge]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Challenge>> update(
    _is.DatabaseSession session,
    List<Challenge> rows, {
    _is.ColumnSelections<ChallengeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Challenge>(
      rows,
      columns: columns?.call(Challenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Challenge]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Challenge> updateRow(
    _is.DatabaseSession session,
    Challenge row, {
    _is.ColumnSelections<ChallengeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Challenge>(
      row,
      columns: columns?.call(Challenge.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Challenge] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Challenge?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ChallengeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Challenge>(
      id,
      columnValues: columnValues(Challenge.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Challenge]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Challenge>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ChallengeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<ChallengeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Challenge>(
      columnValues: columnValues(Challenge.t.updateTable),
      where: where(Challenge.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Challenge]s in the list and returns the deleted rows.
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
  Future<List<Challenge>> delete(
    _is.DatabaseSession session,
    List<Challenge> rows, {
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Challenge>(
      rows,
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Challenge].
  Future<Challenge> deleteRow(
    _is.DatabaseSession session,
    Challenge row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Challenge>(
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
  Future<List<Challenge>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChallengeTable> where,
    _is.OrderByBuilder<ChallengeTable>? orderBy,
    _is.OrderByListBuilder<ChallengeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Challenge>(
      where: where(Challenge.t),
      orderBy: orderBy?.call(Challenge.t),
      orderByList: orderByList?.call(Challenge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Challenge>(
      where: where?.call(Challenge.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Challenge] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChallengeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Challenge>(
      where: where(Challenge.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ChallengeAttachRowRepository {
  const ChallengeAttachRowRepository._();

  /// Creates a relation between the given [Challenge] and [HeritageSite]
  /// by setting the [Challenge]'s foreign key `heritageSiteId` to refer to the [HeritageSite].
  Future<void> heritageSite(
    _is.DatabaseSession session,
    Challenge challenge,
    _imovpp2i.HeritageSite heritageSite, {
    _is.Transaction? transaction,
  }) async {
    if (challenge.id == null) {
      throw ArgumentError.notNull('challenge.id');
    }
    if (heritageSite.id == null) {
      throw ArgumentError.notNull('heritageSite.id');
    }

    var $challenge = challenge.copyWith(heritageSiteId: heritageSite.id);
    await session.db.updateRow<Challenge>(
      $challenge,
      columns: [Challenge.t.heritageSiteId],
      transaction: transaction,
    );
  }
}
