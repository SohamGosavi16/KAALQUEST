/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:aneshannnn_client/src/protocol/protocol.dart' as _i5wq0b4s;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'challenge.dart' as _ijvmy76x;
import 'expedition.dart' as _ik2td68k;
import 'submission_status.dart' as _i7iqgw8x;
import 'user_profile.dart' as _ir2mn8w1;

/// A player's submission for a challenge (solo or within an expedition).
abstract class ChallengeSubmission
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _i5wq0b4s.Protocol().deserialize<_ijvmy76x.Challenge>(
              jsonSerialization['challenge'],
            ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      userProfile: jsonSerialization['userProfile'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['userProfile'],
            ),
      expeditionId: jsonSerialization['expeditionId'] as int?,
      expedition: jsonSerialization['expedition'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ik2td68k.Expedition>(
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
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['verifiedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [ChallengeSubmission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedChallengeSubmission$challenge extends _isc.UndefinedSentinel
    implements _ijvmy76x.Challenge {
  const _UndefinedChallengeSubmission$challenge();
}

class _UndefinedChallengeSubmission$userProfile extends _isc.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedChallengeSubmission$userProfile();
}

class _UndefinedChallengeSubmission$expedition extends _isc.UndefinedSentinel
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
  @_isc.useResult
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
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
  }) {
    return ChallengeSubmission(
      id: id is int? ? id : this.id,
      challengeId: challengeId ?? this.challengeId,
      challenge: challenge is _isc.UndefinedSentinel
          ? this.challenge?.copyWith()
          : challenge,
      userProfileId: userProfileId ?? this.userProfileId,
      userProfile: userProfile is _isc.UndefinedSentinel
          ? this.userProfile?.copyWith()
          : userProfile,
      expeditionId: expeditionId is int? ? expeditionId : this.expeditionId,
      expedition: expedition is _isc.UndefinedSentinel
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
      verifiedAt: verifiedAt is _isc.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
    );
  }
}
