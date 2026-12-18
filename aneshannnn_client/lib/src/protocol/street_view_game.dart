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
import 'street_view_game_status.dart' as _iausd06a;
import 'user_profile.dart' as _ir2mn8w1;

/// A Street View Guess Challenge game session (single-player or expedition-linked).
abstract class StreetViewGame
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StreetViewGame._({
    this.id,
    required this.userProfileId,
    this.userProfile,
    this.expeditionId,
    _iausd06a.StreetViewGameStatus? status,
    int? totalRounds,
    int? currentRoundIndex,
    int? totalScore,
    int? xpAwarded,
    DateTime? startedAt,
    this.completedAt,
  }) : status = status ?? _iausd06a.StreetViewGameStatus.active,
       totalRounds = totalRounds ?? 5,
       currentRoundIndex = currentRoundIndex ?? 1,
       totalScore = totalScore ?? 0,
       xpAwarded = xpAwarded ?? 0,
       startedAt = startedAt ?? DateTime.now();

  factory StreetViewGame({
    int? id,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? expeditionId,
    _iausd06a.StreetViewGameStatus? status,
    int? totalRounds,
    int? currentRoundIndex,
    int? totalScore,
    int? xpAwarded,
    DateTime? startedAt,
    DateTime? completedAt,
  }) = _StreetViewGameImpl;

  factory StreetViewGame.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreetViewGame(
      id: jsonSerialization['id'] as int?,
      userProfileId: jsonSerialization['userProfileId'] as int,
      userProfile: jsonSerialization['userProfile'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['userProfile'],
            ),
      expeditionId: jsonSerialization['expeditionId'] as int?,
      status: jsonSerialization['status'] == null
          ? null
          : _iausd06a.StreetViewGameStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      totalRounds: jsonSerialization['totalRounds'] as int?,
      currentRoundIndex: jsonSerialization['currentRoundIndex'] as int?,
      totalScore: jsonSerialization['totalScore'] as int?,
      xpAwarded: jsonSerialization['xpAwarded'] as int?,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      completedAt: jsonSerialization['completedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['completedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userProfileId;

  _ir2mn8w1.UserProfile? userProfile;

  int? expeditionId;

  _iausd06a.StreetViewGameStatus status;

  int totalRounds;

  int currentRoundIndex;

  int totalScore;

  int xpAwarded;

  DateTime startedAt;

  DateTime? completedAt;

  /// Returns a shallow copy of this [StreetViewGame]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StreetViewGame copyWith({
    int? id,
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedStreetViewGame$userProfile(),
    int? expeditionId,
    _iausd06a.StreetViewGameStatus? status,
    int? totalRounds,
    int? currentRoundIndex,
    int? totalScore,
    int? xpAwarded,
    DateTime? startedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreetViewGame',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJson(),
      if (expeditionId != null) 'expeditionId': expeditionId,
      'status': status.toJson(),
      'totalRounds': totalRounds,
      'currentRoundIndex': currentRoundIndex,
      'totalScore': totalScore,
      'xpAwarded': xpAwarded,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreetViewGame',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJsonForProtocol(),
      if (expeditionId != null) 'expeditionId': expeditionId,
      'status': status.toJson(),
      'totalRounds': totalRounds,
      'currentRoundIndex': currentRoundIndex,
      'totalScore': totalScore,
      'xpAwarded': xpAwarded,
      'startedAt': startedAt.toJson(),
      if (completedAt != null) 'completedAt': completedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStreetViewGame$userProfile extends _isc.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedStreetViewGame$userProfile();
}

class _StreetViewGameImpl extends StreetViewGame {
  _StreetViewGameImpl({
    int? id,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? expeditionId,
    _iausd06a.StreetViewGameStatus? status,
    int? totalRounds,
    int? currentRoundIndex,
    int? totalScore,
    int? xpAwarded,
    DateTime? startedAt,
    DateTime? completedAt,
  }) : super._(
         id: id,
         userProfileId: userProfileId,
         userProfile: userProfile,
         expeditionId: expeditionId,
         status: status,
         totalRounds: totalRounds,
         currentRoundIndex: currentRoundIndex,
         totalScore: totalScore,
         xpAwarded: xpAwarded,
         startedAt: startedAt,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [StreetViewGame]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StreetViewGame copyWith({
    Object? id = _Undefined,
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedStreetViewGame$userProfile(),
    Object? expeditionId = _Undefined,
    _iausd06a.StreetViewGameStatus? status,
    int? totalRounds,
    int? currentRoundIndex,
    int? totalScore,
    int? xpAwarded,
    DateTime? startedAt,
    DateTime? completedAt = const _isc.$UndefinedDateTime(),
  }) {
    return StreetViewGame(
      id: id is int? ? id : this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      userProfile: userProfile is _isc.UndefinedSentinel
          ? this.userProfile?.copyWith()
          : userProfile,
      expeditionId: expeditionId is int? ? expeditionId : this.expeditionId,
      status: status ?? this.status,
      totalRounds: totalRounds ?? this.totalRounds,
      currentRoundIndex: currentRoundIndex ?? this.currentRoundIndex,
      totalScore: totalScore ?? this.totalScore,
      xpAwarded: xpAwarded ?? this.xpAwarded,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt is _isc.UndefinedSentinel
          ? this.completedAt
          : completedAt,
    );
  }
}
