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
import 'challenge.dart' as _ijvmy76x;
import 'expedition.dart' as _ik2td68k;
import 'submission_status.dart' as _i7iqgw8x;
import 'user_profile.dart' as _ir2mn8w1;

/// A player's submission for a challenge (solo or within an expedition).
abstract class ChallengeSubmission
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ChallengeSubmission._({
    this.id,
    required this.challengeId,
    this.challenge,
    required this.userProfileId,
    this.userProfile,
    this.expeditionId,
    this.expedition,
    this.answerText,
    this.photoStoragePath,
    this.submittedLatitude,
    this.submittedLongitude,
    _i7iqgw8x.SubmissionStatus? verificationStatus,
    this.verificationNotes,
    this.explanation,
    this.sourceAttribution,
    this.correctAnswer,
    int? xpAwarded,
    DateTime? submittedAt,
    this.verifiedAt,
  }) : verificationStatus =
           verificationStatus ?? _i7iqgw8x.SubmissionStatus.pending,
       xpAwarded = xpAwarded ?? 0,
       submittedAt = submittedAt ?? DateTime.now();

  factory ChallengeSubmission({
    int? id,
    required int challengeId,
    _ijvmy76x.Challenge? challenge,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? expeditionId,
    _ik2td68k.Expedition? expedition,
    String? answerText,
    String? photoStoragePath,
    double? submittedLatitude,
    double? submittedLongitude,
    _i7iqgw8x.SubmissionStatus? verificationStatus,
    String? verificationNotes,
    String? explanation,
    String? sourceAttribution,
    String? correctAnswer,
    int? xpAwarded,
    DateTime? submittedAt,
    DateTime? verifiedAt,
  }) = _ChallengeSubmissionImpl;

  factory ChallengeSubmission.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChallengeSubmission(
      id: jsonSerialization['id'] as int?,
      challengeId: jsonSerialization['challengeId'] as int,
      challenge: jsonSerialization['challenge'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ijvmy76x.Challenge>(
              jsonSerialization['challenge'],
            ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      userProfile: jsonSerialization['userProfile'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['userProfile'],
            ),
      expeditionId: jsonSerialization['expeditionId'] as int?,
      expedition: jsonSerialization['expedition'] == null
          ? null
          : _i5437qzf.Protocol().deserialize<_ik2td68k.Expedition>(
              jsonSerialization['expedition'],
            ),
      answerText: jsonSerialization['answerText'] as String?,
      photoStoragePath: jsonSerialization['photoStoragePath'] as String?,
      submittedLatitude: (jsonSerialization['submittedLatitude'] as num?)
          ?.toDouble(),
      submittedLongitude: (jsonSerialization['submittedLongitude'] as num?)
          ?.toDouble(),
      verificationStatus: jsonSerialization['verificationStatus'] == null
          ? null
          : _i7iqgw8x.SubmissionStatus.fromJson(
              (jsonSerialization['verificationStatus'] as String),
            ),
      verificationNotes: jsonSerialization['verificationNotes'] as String?,
      explanation: jsonSerialization['explanation'] as String?,
      sourceAttribution: jsonSerialization['sourceAttribution'] as String?,
      correctAnswer: jsonSerialization['correctAnswer'] as String?,
      xpAwarded: jsonSerialization['xpAwarded'] as int?,
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['verifiedAt']),
    );
  }

  static final t = ChallengeSubmissionTable();

  static const db = ChallengeSubmissionRepository._();

  @override
  int? id;

  int challengeId;

  /// Challenge being answered.
  _ijvmy76x.Challenge? challenge;

  int userProfileId;

  /// Player who submitted the attempt.
  _ir2mn8w1.UserProfile? userProfile;

  /// Optional expedition ID for multiplayer scoring.
  int? expeditionId;

  /// Optional expedition context for multiplayer scoring.
  _ik2td68k.Expedition? expedition;

  /// Text answer for quiz or riddle challenges.
  String? answerText;

  /// Object storage reference path for photo evidence (never raw bytes).
  String? photoStoragePath;

  /// Submitted latitude for GPS or geotagged photo verification.
  double? submittedLatitude;

  /// Submitted longitude for GPS or geotagged photo verification.
  double? submittedLongitude;

  /// Verification status of the submission.
  _i7iqgw8x.SubmissionStatus verificationStatus;

  /// Optional notes explaining verification outcome.
  String? verificationNotes;

  /// Educational explanation revealed after submission.
  String? explanation;

  /// Source attribution for the verified answer.
  String? sourceAttribution;

  /// Correct answer revealed after submission.
  String? correctAnswer;

  /// XP actually awarded for this submission.
  int xpAwarded;

  /// Timestamp when the submission was created.
  DateTime submittedAt;

  /// Timestamp when the submission was verified.
  DateTime? verifiedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ChallengeSubmission]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ChallengeSubmission copyWith({
    int? id,
    int? challengeId,
    _ijvmy76x.Challenge? challenge =
        const _UndefinedChallengeSubmission$challenge(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedChallengeSubmission$userProfile(),
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedChallengeSubmission$expedition(),
    String? answerText,
    String? photoStoragePath,
    double? submittedLatitude,
    double? submittedLongitude,
    _i7iqgw8x.SubmissionStatus? verificationStatus,
    String? verificationNotes,
    String? explanation,
    String? sourceAttribution,
    String? correctAnswer,
    int? xpAwarded,
    DateTime? submittedAt,
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChallengeSubmission',
      if (id != null) 'id': id,
      'challengeId': challengeId,
      if (challenge != null) 'challenge': challenge?.toJson(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJson(),
      if (expeditionId != null) 'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJson(),
      if (answerText != null) 'answerText': answerText,
      if (photoStoragePath != null) 'photoStoragePath': photoStoragePath,
      if (submittedLatitude != null) 'submittedLatitude': submittedLatitude,
      if (submittedLongitude != null) 'submittedLongitude': submittedLongitude,
      'verificationStatus': verificationStatus.toJson(),
      if (verificationNotes != null) 'verificationNotes': verificationNotes,
      if (explanation != null) 'explanation': explanation,
      if (sourceAttribution != null) 'sourceAttribution': sourceAttribution,
      if (correctAnswer != null) 'correctAnswer': correctAnswer,
      'xpAwarded': xpAwarded,
      'submittedAt': submittedAt.toJson(),
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChallengeSubmission',
      if (id != null) 'id': id,
      'challengeId': challengeId,
      if (challenge != null) 'challenge': challenge?.toJsonForProtocol(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJsonForProtocol(),
      if (expeditionId != null) 'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJsonForProtocol(),
      if (answerText != null) 'answerText': answerText,
      if (photoStoragePath != null) 'photoStoragePath': photoStoragePath,
      if (submittedLatitude != null) 'submittedLatitude': submittedLatitude,
      if (submittedLongitude != null) 'submittedLongitude': submittedLongitude,
      'verificationStatus': verificationStatus.toJson(),
      if (verificationNotes != null) 'verificationNotes': verificationNotes,
      if (explanation != null) 'explanation': explanation,
      if (sourceAttribution != null) 'sourceAttribution': sourceAttribution,
      if (correctAnswer != null) 'correctAnswer': correctAnswer,
      'xpAwarded': xpAwarded,
      'submittedAt': submittedAt.toJson(),
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
    };
  }

  static ChallengeSubmissionInclude include({
    _ijvmy76x.ChallengeInclude? challenge,
    _ir2mn8w1.UserProfileInclude? userProfile,
    _ik2td68k.ExpeditionInclude? expedition,
  }) {
    return ChallengeSubmissionInclude._(
      challenge: challenge,
      userProfile: userProfile,
      expedition: expedition,
    );
  }

  static ChallengeSubmissionIncludeList includeList({
    _is.WhereExpressionBuilder<ChallengeSubmissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeSubmissionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeSubmissionTable>? orderByList,
    ChallengeSubmissionInclude? include,
  }) {
    return ChallengeSubmissionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChallengeSubmission.t),
      orderByList: orderByList?.call(ChallengeSubmission.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedChallengeSubmission$challenge extends _is.UndefinedSentinel
    implements _ijvmy76x.Challenge {
  const _UndefinedChallengeSubmission$challenge();
}

class _UndefinedChallengeSubmission$userProfile extends _is.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedChallengeSubmission$userProfile();
}

class _UndefinedChallengeSubmission$expedition extends _is.UndefinedSentinel
    implements _ik2td68k.Expedition {
  const _UndefinedChallengeSubmission$expedition();
}

class _ChallengeSubmissionImpl extends ChallengeSubmission {
  _ChallengeSubmissionImpl({
    int? id,
    required int challengeId,
    _ijvmy76x.Challenge? challenge,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? expeditionId,
    _ik2td68k.Expedition? expedition,
    String? answerText,
    String? photoStoragePath,
    double? submittedLatitude,
    double? submittedLongitude,
    _i7iqgw8x.SubmissionStatus? verificationStatus,
    String? verificationNotes,
    String? explanation,
    String? sourceAttribution,
    String? correctAnswer,
    int? xpAwarded,
    DateTime? submittedAt,
    DateTime? verifiedAt,
  }) : super._(
         id: id,
         challengeId: challengeId,
         challenge: challenge,
         userProfileId: userProfileId,
         userProfile: userProfile,
         expeditionId: expeditionId,
         expedition: expedition,
         answerText: answerText,
         photoStoragePath: photoStoragePath,
         submittedLatitude: submittedLatitude,
         submittedLongitude: submittedLongitude,
         verificationStatus: verificationStatus,
         verificationNotes: verificationNotes,
         explanation: explanation,
         sourceAttribution: sourceAttribution,
         correctAnswer: correctAnswer,
         xpAwarded: xpAwarded,
         submittedAt: submittedAt,
         verifiedAt: verifiedAt,
       );

  /// Returns a shallow copy of this [ChallengeSubmission]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ChallengeSubmission copyWith({
    Object? id = _Undefined,
    int? challengeId,
    _ijvmy76x.Challenge? challenge =
        const _UndefinedChallengeSubmission$challenge(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedChallengeSubmission$userProfile(),
    Object? expeditionId = _Undefined,
    _ik2td68k.Expedition? expedition =
        const _UndefinedChallengeSubmission$expedition(),
    Object? answerText = _Undefined,
    Object? photoStoragePath = _Undefined,
    Object? submittedLatitude = _Undefined,
    Object? submittedLongitude = _Undefined,
    _i7iqgw8x.SubmissionStatus? verificationStatus,
    Object? verificationNotes = _Undefined,
    Object? explanation = _Undefined,
    Object? sourceAttribution = _Undefined,
    Object? correctAnswer = _Undefined,
    int? xpAwarded,
    DateTime? submittedAt,
    DateTime? verifiedAt = const _is.$UndefinedDateTime(),
  }) {
    return ChallengeSubmission(
      id: id is int? ? id : this.id,
      challengeId: challengeId ?? this.challengeId,
      challenge: challenge is _is.UndefinedSentinel
          ? this.challenge?.copyWith()
          : challenge,
      userProfileId: userProfileId ?? this.userProfileId,
      userProfile: userProfile is _is.UndefinedSentinel
          ? this.userProfile?.copyWith()
          : userProfile,
      expeditionId: expeditionId is int? ? expeditionId : this.expeditionId,
      expedition: expedition is _is.UndefinedSentinel
          ? this.expedition?.copyWith()
          : expedition,
      answerText: answerText is String? ? answerText : this.answerText,
      photoStoragePath: photoStoragePath is String?
          ? photoStoragePath
          : this.photoStoragePath,
      submittedLatitude: submittedLatitude is double?
          ? submittedLatitude
          : this.submittedLatitude,
      submittedLongitude: submittedLongitude is double?
          ? submittedLongitude
          : this.submittedLongitude,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verificationNotes: verificationNotes is String?
          ? verificationNotes
          : this.verificationNotes,
      explanation: explanation is String? ? explanation : this.explanation,
      sourceAttribution: sourceAttribution is String?
          ? sourceAttribution
          : this.sourceAttribution,
      correctAnswer: correctAnswer is String?
          ? correctAnswer
          : this.correctAnswer,
      xpAwarded: xpAwarded ?? this.xpAwarded,
      submittedAt: submittedAt ?? this.submittedAt,
      verifiedAt: verifiedAt is _is.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
    );
  }
}

class ChallengeSubmissionUpdateTable
    extends _is.UpdateTable<ChallengeSubmissionTable> {
  ChallengeSubmissionUpdateTable(super.table);

  _is.ColumnValue<int, int> challengeId(int value) => _is.ColumnValue(
    table.challengeId,
    value,
  );

  _is.ColumnValue<int, int> userProfileId(int value) => _is.ColumnValue(
    table.userProfileId,
    value,
  );

  _is.ColumnValue<int, int> expeditionId(int? value) => _is.ColumnValue(
    table.expeditionId,
    value,
  );

  _is.ColumnValue<String, String> answerText(String? value) => _is.ColumnValue(
    table.answerText,
    value,
  );

  _is.ColumnValue<String, String> photoStoragePath(String? value) =>
      _is.ColumnValue(
        table.photoStoragePath,
        value,
      );

  _is.ColumnValue<double, double> submittedLatitude(double? value) =>
      _is.ColumnValue(
        table.submittedLatitude,
        value,
      );

  _is.ColumnValue<double, double> submittedLongitude(double? value) =>
      _is.ColumnValue(
        table.submittedLongitude,
        value,
      );

  _is.ColumnValue<_i7iqgw8x.SubmissionStatus, _i7iqgw8x.SubmissionStatus>
  verificationStatus(_i7iqgw8x.SubmissionStatus value) => _is.ColumnValue(
    table.verificationStatus,
    value,
  );

  _is.ColumnValue<String, String> verificationNotes(String? value) =>
      _is.ColumnValue(
        table.verificationNotes,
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

  _is.ColumnValue<String, String> correctAnswer(String? value) =>
      _is.ColumnValue(
        table.correctAnswer,
        value,
      );

  _is.ColumnValue<int, int> xpAwarded(int value) => _is.ColumnValue(
    table.xpAwarded,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime value) =>
      _is.ColumnValue(
        table.submittedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> verifiedAt(DateTime? value) =>
      _is.ColumnValue(
        table.verifiedAt,
        value,
      );
}

class ChallengeSubmissionTable extends _is.Table<int?> {
  ChallengeSubmissionTable({super.tableRelation})
    : super(tableName: 'challenge_submissions') {
    updateTable = ChallengeSubmissionUpdateTable(this);
    challengeId = _is.ColumnInt(
      'challengeId',
      this,
    );
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    expeditionId = _is.ColumnInt(
      'expeditionId',
      this,
    );
    answerText = _is.ColumnString(
      'answerText',
      this,
    );
    photoStoragePath = _is.ColumnString(
      'photoStoragePath',
      this,
    );
    submittedLatitude = _is.ColumnDouble(
      'submittedLatitude',
      this,
    );
    submittedLongitude = _is.ColumnDouble(
      'submittedLongitude',
      this,
    );
    verificationStatus = _is.ColumnEnum(
      'verificationStatus',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    verificationNotes = _is.ColumnString(
      'verificationNotes',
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
    correctAnswer = _is.ColumnString(
      'correctAnswer',
      this,
    );
    xpAwarded = _is.ColumnInt(
      'xpAwarded',
      this,
      hasDefault: true,
    );
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
      this,
      hasDefault: true,
    );
    verifiedAt = _is.ColumnDateTime(
      'verifiedAt',
      this,
    );
  }

  late final ChallengeSubmissionUpdateTable updateTable;

  late final _is.ColumnInt challengeId;

  /// Challenge being answered.
  _ijvmy76x.ChallengeTable? _challenge;

  late final _is.ColumnInt userProfileId;

  /// Player who submitted the attempt.
  _ir2mn8w1.UserProfileTable? _userProfile;

  /// Optional expedition ID for multiplayer scoring.
  late final _is.ColumnInt expeditionId;

  /// Optional expedition context for multiplayer scoring.
  _ik2td68k.ExpeditionTable? _expedition;

  /// Text answer for quiz or riddle challenges.
  late final _is.ColumnString answerText;

  /// Object storage reference path for photo evidence (never raw bytes).
  late final _is.ColumnString photoStoragePath;

  /// Submitted latitude for GPS or geotagged photo verification.
  late final _is.ColumnDouble submittedLatitude;

  /// Submitted longitude for GPS or geotagged photo verification.
  late final _is.ColumnDouble submittedLongitude;

  /// Verification status of the submission.
  late final _is.ColumnEnum<_i7iqgw8x.SubmissionStatus> verificationStatus;

  /// Optional notes explaining verification outcome.
  late final _is.ColumnString verificationNotes;

  /// Educational explanation revealed after submission.
  late final _is.ColumnString explanation;

  /// Source attribution for the verified answer.
  late final _is.ColumnString sourceAttribution;

  /// Correct answer revealed after submission.
  late final _is.ColumnString correctAnswer;

  /// XP actually awarded for this submission.
  late final _is.ColumnInt xpAwarded;

  /// Timestamp when the submission was created.
  late final _is.ColumnDateTime submittedAt;

  /// Timestamp when the submission was verified.
  late final _is.ColumnDateTime verifiedAt;

  _ijvmy76x.ChallengeTable get challenge {
    if (_challenge != null) return _challenge!;
    _challenge = _is.createRelationTable(
      relationFieldName: 'challenge',
      field: ChallengeSubmission.t.challengeId,
      foreignField: _ijvmy76x.Challenge.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ijvmy76x.ChallengeTable(tableRelation: foreignTableRelation),
    );
    return _challenge!;
  }

  _ir2mn8w1.UserProfileTable get userProfile {
    if (_userProfile != null) return _userProfile!;
    _userProfile = _is.createRelationTable(
      relationFieldName: 'userProfile',
      field: ChallengeSubmission.t.userProfileId,
      foreignField: _ir2mn8w1.UserProfile.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _ir2mn8w1.UserProfileTable(tableRelation: foreignTableRelation),
    );
    return _userProfile!;
  }

  _ik2td68k.ExpeditionTable get expedition {
    if (_expedition != null) return _expedition!;
    _expedition = _is.createRelationTable(
      relationFieldName: 'expedition',
      field: ChallengeSubmission.t.expeditionId,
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
    challengeId,
    userProfileId,
    expeditionId,
    answerText,
    photoStoragePath,
    submittedLatitude,
    submittedLongitude,
    verificationStatus,
    verificationNotes,
    explanation,
    sourceAttribution,
    correctAnswer,
    xpAwarded,
    submittedAt,
    verifiedAt,
  ];

  @override
  _is.Table? getRelationTable(String relationField) {
    if (relationField == 'challenge') {
      return challenge;
    }
    if (relationField == 'userProfile') {
      return userProfile;
    }
    if (relationField == 'expedition') {
      return expedition;
    }
    return null;
  }
}

class ChallengeSubmissionInclude extends _is.IncludeObject {
  ChallengeSubmissionInclude._({
    _ijvmy76x.ChallengeInclude? challenge,
    _ir2mn8w1.UserProfileInclude? userProfile,
    _ik2td68k.ExpeditionInclude? expedition,
  }) {
    _challenge = challenge;
    _userProfile = userProfile;
    _expedition = expedition;
  }

  _ijvmy76x.ChallengeInclude? _challenge;

  _ir2mn8w1.UserProfileInclude? _userProfile;

  _ik2td68k.ExpeditionInclude? _expedition;

  @override
  Map<String, _is.Include?> get includes => {
    'challenge': _challenge,
    'userProfile': _userProfile,
    'expedition': _expedition,
  };

  @override
  _is.Table<int?> get table => ChallengeSubmission.t;
}

class ChallengeSubmissionIncludeList extends _is.IncludeList {
  ChallengeSubmissionIncludeList._({
    _is.WhereExpressionBuilder<ChallengeSubmissionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ChallengeSubmission.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ChallengeSubmission.t;
}

class ChallengeSubmissionRepository {
  const ChallengeSubmissionRepository._();

  final attachRow = const ChallengeSubmissionAttachRowRepository._();

  final detachRow = const ChallengeSubmissionDetachRowRepository._();

  /// Returns a list of [ChallengeSubmission]s matching the given query parameters.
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
  Future<List<ChallengeSubmission>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeSubmissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeSubmissionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeSubmissionTable>? orderByList,
    _is.Transaction? transaction,
    ChallengeSubmissionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ChallengeSubmission>(
      where: where?.call(ChallengeSubmission.t),
      orderBy: orderBy?.call(ChallengeSubmission.t),
      orderByList: orderByList?.call(ChallengeSubmission.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ChallengeSubmission]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ChallengeSubmission.t`.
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
  _ida.Stream<List<ChallengeSubmission>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeSubmissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeSubmissionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeSubmissionTable>? orderByList,
    ChallengeSubmissionInclude? include,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ChallengeSubmission>(
      where: where?.call(ChallengeSubmission.t),
      orderBy: orderBy?.call(ChallengeSubmission.t),
      orderByList: orderByList?.call(ChallengeSubmission.t),
      limit: limit,
      offset: offset,
      include: include,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ChallengeSubmission] matching the given query parameters.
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
  Future<ChallengeSubmission?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeSubmissionTable>? where,
    int? offset,
    _is.OrderByBuilder<ChallengeSubmissionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeSubmissionTable>? orderByList,
    _is.Transaction? transaction,
    ChallengeSubmissionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ChallengeSubmission>(
      where: where?.call(ChallengeSubmission.t),
      orderBy: orderBy?.call(ChallengeSubmission.t),
      orderByList: orderByList?.call(ChallengeSubmission.t),
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ChallengeSubmission] by its [id] or null if no such row exists.
  Future<ChallengeSubmission?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    ChallengeSubmissionInclude? include,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ChallengeSubmission>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ChallengeSubmission]s in the list and returns the inserted rows.
  ///
  /// The returned [ChallengeSubmission]s will have their `id` fields set.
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
  Future<List<ChallengeSubmission>> insert(
    _is.DatabaseSession session,
    List<ChallengeSubmission> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ChallengeSubmission>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ChallengeSubmission] and returns the inserted row.
  ///
  /// The returned [ChallengeSubmission] will have its `id` field set.
  Future<ChallengeSubmission> insertRow(
    _is.DatabaseSession session,
    ChallengeSubmission row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ChallengeSubmission>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ChallengeSubmission]s in the list and returns the resulting rows.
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
  /// The returned [ChallengeSubmission]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChallengeSubmission>> upsert(
    _is.DatabaseSession session,
    List<ChallengeSubmission> rows, {
    required _is.ColumnSelections<ChallengeSubmissionTable> conflictColumns,
    _is.ColumnSelections<ChallengeSubmissionTable>? updateColumns,
    _is.WhereExpressionBuilder<ChallengeSubmissionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ChallengeSubmission>(
      rows,
      conflictColumns: conflictColumns(ChallengeSubmission.t),
      updateColumns: updateColumns?.call(ChallengeSubmission.t),
      updateWhere: updateWhere?.call(ChallengeSubmission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ChallengeSubmission] and returns the resulting row.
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
  /// The returned [ChallengeSubmission] will have its `id` field set.
  Future<ChallengeSubmission?> upsertRow(
    _is.DatabaseSession session,
    ChallengeSubmission row, {
    required _is.ColumnSelections<ChallengeSubmissionTable> conflictColumns,
    _is.ColumnSelections<ChallengeSubmissionTable>? updateColumns,
    _is.WhereExpressionBuilder<ChallengeSubmissionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ChallengeSubmission>(
      row,
      conflictColumns: conflictColumns(ChallengeSubmission.t),
      updateColumns: updateColumns?.call(ChallengeSubmission.t),
      updateWhere: updateWhere?.call(ChallengeSubmission.t),
      transaction: transaction,
    );
  }

  /// Updates all [ChallengeSubmission]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChallengeSubmission>> update(
    _is.DatabaseSession session,
    List<ChallengeSubmission> rows, {
    _is.ColumnSelections<ChallengeSubmissionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ChallengeSubmission>(
      rows,
      columns: columns?.call(ChallengeSubmission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ChallengeSubmission]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ChallengeSubmission> updateRow(
    _is.DatabaseSession session,
    ChallengeSubmission row, {
    _is.ColumnSelections<ChallengeSubmissionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ChallengeSubmission>(
      row,
      columns: columns?.call(ChallengeSubmission.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ChallengeSubmission] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ChallengeSubmission?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ChallengeSubmissionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ChallengeSubmission>(
      id,
      columnValues: columnValues(ChallengeSubmission.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ChallengeSubmission]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChallengeSubmission>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ChallengeSubmissionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ChallengeSubmissionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeSubmissionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeSubmissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ChallengeSubmission>(
      columnValues: columnValues(ChallengeSubmission.t.updateTable),
      where: where(ChallengeSubmission.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChallengeSubmission.t),
      orderByList: orderByList?.call(ChallengeSubmission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ChallengeSubmission]s in the list and returns the deleted rows.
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
  Future<List<ChallengeSubmission>> delete(
    _is.DatabaseSession session,
    List<ChallengeSubmission> rows, {
    _is.OrderByBuilder<ChallengeSubmissionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeSubmissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ChallengeSubmission>(
      rows,
      orderBy: orderBy?.call(ChallengeSubmission.t),
      orderByList: orderByList?.call(ChallengeSubmission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ChallengeSubmission].
  Future<ChallengeSubmission> deleteRow(
    _is.DatabaseSession session,
    ChallengeSubmission row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ChallengeSubmission>(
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
  Future<List<ChallengeSubmission>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChallengeSubmissionTable> where,
    _is.OrderByBuilder<ChallengeSubmissionTable>? orderBy,
    _is.OrderByListBuilder<ChallengeSubmissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ChallengeSubmission>(
      where: where(ChallengeSubmission.t),
      orderBy: orderBy?.call(ChallengeSubmission.t),
      orderByList: orderByList?.call(ChallengeSubmission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeSubmissionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ChallengeSubmission>(
      where: where?.call(ChallengeSubmission.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ChallengeSubmission] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChallengeSubmissionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ChallengeSubmission>(
      where: where(ChallengeSubmission.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class ChallengeSubmissionAttachRowRepository {
  const ChallengeSubmissionAttachRowRepository._();

  /// Creates a relation between the given [ChallengeSubmission] and [Challenge]
  /// by setting the [ChallengeSubmission]'s foreign key `challengeId` to refer to the [Challenge].
  Future<void> challenge(
    _is.DatabaseSession session,
    ChallengeSubmission challengeSubmission,
    _ijvmy76x.Challenge challenge, {
    _is.Transaction? transaction,
  }) async {
    if (challengeSubmission.id == null) {
      throw ArgumentError.notNull('challengeSubmission.id');
    }
    if (challenge.id == null) {
      throw ArgumentError.notNull('challenge.id');
    }

    var $challengeSubmission = challengeSubmission.copyWith(
      challengeId: challenge.id,
    );
    await session.db.updateRow<ChallengeSubmission>(
      $challengeSubmission,
      columns: [ChallengeSubmission.t.challengeId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ChallengeSubmission] and [UserProfile]
  /// by setting the [ChallengeSubmission]'s foreign key `userProfileId` to refer to the [UserProfile].
  Future<void> userProfile(
    _is.DatabaseSession session,
    ChallengeSubmission challengeSubmission,
    _ir2mn8w1.UserProfile userProfile, {
    _is.Transaction? transaction,
  }) async {
    if (challengeSubmission.id == null) {
      throw ArgumentError.notNull('challengeSubmission.id');
    }
    if (userProfile.id == null) {
      throw ArgumentError.notNull('userProfile.id');
    }

    var $challengeSubmission = challengeSubmission.copyWith(
      userProfileId: userProfile.id,
    );
    await session.db.updateRow<ChallengeSubmission>(
      $challengeSubmission,
      columns: [ChallengeSubmission.t.userProfileId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [ChallengeSubmission] and [Expedition]
  /// by setting the [ChallengeSubmission]'s foreign key `expeditionId` to refer to the [Expedition].
  Future<void> expedition(
    _is.DatabaseSession session,
    ChallengeSubmission challengeSubmission,
    _ik2td68k.Expedition expedition, {
    _is.Transaction? transaction,
  }) async {
    if (challengeSubmission.id == null) {
      throw ArgumentError.notNull('challengeSubmission.id');
    }
    if (expedition.id == null) {
      throw ArgumentError.notNull('expedition.id');
    }

    var $challengeSubmission = challengeSubmission.copyWith(
      expeditionId: expedition.id,
    );
    await session.db.updateRow<ChallengeSubmission>(
      $challengeSubmission,
      columns: [ChallengeSubmission.t.expeditionId],
      transaction: transaction,
    );
  }
}

class ChallengeSubmissionDetachRowRepository {
  const ChallengeSubmissionDetachRowRepository._();

  /// Detaches the relation between this [ChallengeSubmission] and the [Expedition] set in `expedition`
  /// by setting the [ChallengeSubmission]'s foreign key `expeditionId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> expedition(
    _is.DatabaseSession session,
    ChallengeSubmission challengeSubmission, {
    _is.Transaction? transaction,
  }) async {
    if (challengeSubmission.id == null) {
      throw ArgumentError.notNull('challengeSubmission.id');
    }

    var $challengeSubmission = challengeSubmission.copyWith(expeditionId: null);
    await session.db.updateRow<ChallengeSubmission>(
      $challengeSubmission,
      columns: [ChallengeSubmission.t.expeditionId],
      transaction: transaction,
    );
  }
}
