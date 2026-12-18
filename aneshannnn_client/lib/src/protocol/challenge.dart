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
import 'challenge_type.dart' as _ige9e9ad;
import 'heritage_site.dart' as _imovpp2i;

/// A photo, quiz, riddle, or GPS challenge tied to a heritage site.
abstract class Challenge
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _i5wq0b4s.Protocol().deserialize<_imovpp2i.HeritageSite>(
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
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      orderIndex: jsonSerialization['orderIndex'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [Challenge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedChallenge$heritageSite extends _isc.UndefinedSentinel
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
  @_isc.useResult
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
      heritageSite: heritageSite is _isc.UndefinedSentinel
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
