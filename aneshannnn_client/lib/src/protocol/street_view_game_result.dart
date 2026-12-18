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
import 'street_view_game.dart' as _iuo6a447;
import 'user_profile.dart' as _ir2mn8w1;

/// Final persisted result for a completed StreetViewGame.
abstract class StreetViewGameResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StreetViewGameResult._({
    this.id,
    required this.gameId,
    this.game,
    required this.userProfileId,
    this.userProfile,
    required this.totalScore,
    required this.correctMonumentsCount,
    required this.averageDistanceMeters,
    required this.xpAwarded,
    DateTime? completedAt,
  }) : completedAt = completedAt ?? DateTime.now();

  factory StreetViewGameResult({
    int? id,
    required int gameId,
    _iuo6a447.StreetViewGame? game,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    required int totalScore,
    required int correctMonumentsCount,
    required double averageDistanceMeters,
    required int xpAwarded,
    DateTime? completedAt,
  }) = _StreetViewGameResultImpl;

  factory StreetViewGameResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StreetViewGameResult(
      id: jsonSerialization['id'] as int?,
      gameId: jsonSerialization['gameId'] as int,
      game: jsonSerialization['game'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_iuo6a447.StreetViewGame>(
              jsonSerialization['game'],
            ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      userProfile: jsonSerialization['userProfile'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['userProfile'],
            ),
      totalScore: jsonSerialization['totalScore'] as int,
      correctMonumentsCount: jsonSerialization['correctMonumentsCount'] as int,
      averageDistanceMeters: (jsonSerialization['averageDistanceMeters'] as num)
          .toDouble(),
      xpAwarded: jsonSerialization['xpAwarded'] as int,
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

  int gameId;

  _iuo6a447.StreetViewGame? game;

  int userProfileId;

  _ir2mn8w1.UserProfile? userProfile;

  int totalScore;

  int correctMonumentsCount;

  double averageDistanceMeters;

  int xpAwarded;

  DateTime completedAt;

  /// Returns a shallow copy of this [StreetViewGameResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StreetViewGameResult copyWith({
    int? id,
    int? gameId,
    _iuo6a447.StreetViewGame? game =
        const _UndefinedStreetViewGameResult$game(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedStreetViewGameResult$userProfile(),
    int? totalScore,
    int? correctMonumentsCount,
    double? averageDistanceMeters,
    int? xpAwarded,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreetViewGameResult',
      if (id != null) 'id': id,
      'gameId': gameId,
      if (game != null) 'game': game?.toJson(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJson(),
      'totalScore': totalScore,
      'correctMonumentsCount': correctMonumentsCount,
      'averageDistanceMeters': averageDistanceMeters,
      'xpAwarded': xpAwarded,
      'completedAt': completedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreetViewGameResult',
      if (id != null) 'id': id,
      'gameId': gameId,
      if (game != null) 'game': game?.toJsonForProtocol(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJsonForProtocol(),
      'totalScore': totalScore,
      'correctMonumentsCount': correctMonumentsCount,
      'averageDistanceMeters': averageDistanceMeters,
      'xpAwarded': xpAwarded,
      'completedAt': completedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStreetViewGameResult$game extends _isc.UndefinedSentinel
    implements _iuo6a447.StreetViewGame {
  const _UndefinedStreetViewGameResult$game();
}

class _UndefinedStreetViewGameResult$userProfile extends _isc.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedStreetViewGameResult$userProfile();
}

class _StreetViewGameResultImpl extends StreetViewGameResult {
  _StreetViewGameResultImpl({
    int? id,
    required int gameId,
    _iuo6a447.StreetViewGame? game,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    required int totalScore,
    required int correctMonumentsCount,
    required double averageDistanceMeters,
    required int xpAwarded,
    DateTime? completedAt,
  }) : super._(
         id: id,
         gameId: gameId,
         game: game,
         userProfileId: userProfileId,
         userProfile: userProfile,
         totalScore: totalScore,
         correctMonumentsCount: correctMonumentsCount,
         averageDistanceMeters: averageDistanceMeters,
         xpAwarded: xpAwarded,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [StreetViewGameResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StreetViewGameResult copyWith({
    Object? id = _Undefined,
    int? gameId,
    _iuo6a447.StreetViewGame? game =
        const _UndefinedStreetViewGameResult$game(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedStreetViewGameResult$userProfile(),
    int? totalScore,
    int? correctMonumentsCount,
    double? averageDistanceMeters,
    int? xpAwarded,
    DateTime? completedAt,
  }) {
    return StreetViewGameResult(
      id: id is int? ? id : this.id,
      gameId: gameId ?? this.gameId,
      game: game is _isc.UndefinedSentinel ? this.game?.copyWith() : game,
      userProfileId: userProfileId ?? this.userProfileId,
      userProfile: userProfile is _isc.UndefinedSentinel
          ? this.userProfile?.copyWith()
          : userProfile,
      totalScore: totalScore ?? this.totalScore,
      correctMonumentsCount:
          correctMonumentsCount ?? this.correctMonumentsCount,
      averageDistanceMeters:
          averageDistanceMeters ?? this.averageDistanceMeters,
      xpAwarded: xpAwarded ?? this.xpAwarded,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
