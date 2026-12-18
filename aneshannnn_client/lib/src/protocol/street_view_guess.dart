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
import 'street_view_round.dart' as _iq4395q9;
import 'user_profile.dart' as _ir2mn8w1;

/// Player's submitted monument & map coordinate guess for a StreetViewRound.
abstract class StreetViewGuess
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StreetViewGuess._({
    this.id,
    required this.roundId,
    this.round,
    required this.userProfileId,
    this.userProfile,
    this.guessedSiteId,
    this.guessedLatitude,
    this.guessedLongitude,
    this.distanceMeters,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    DateTime? submittedAt,
  }) : monumentScore = monumentScore ?? 0,
       locationScore = locationScore ?? 0,
       totalScore = totalScore ?? 0,
       isCorrectMonument = isCorrectMonument ?? false,
       isTimedOut = isTimedOut ?? false,
       submittedAt = submittedAt ?? DateTime.now();

  factory StreetViewGuess({
    int? id,
    required int roundId,
    _iq4395q9.StreetViewRound? round,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceMeters,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    DateTime? submittedAt,
  }) = _StreetViewGuessImpl;

  factory StreetViewGuess.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreetViewGuess(
      id: jsonSerialization['id'] as int?,
      roundId: jsonSerialization['roundId'] as int,
      round: jsonSerialization['round'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_iq4395q9.StreetViewRound>(
              jsonSerialization['round'],
            ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      userProfile: jsonSerialization['userProfile'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['userProfile'],
            ),
      guessedSiteId: jsonSerialization['guessedSiteId'] as int?,
      guessedLatitude: (jsonSerialization['guessedLatitude'] as num?)
          ?.toDouble(),
      guessedLongitude: (jsonSerialization['guessedLongitude'] as num?)
          ?.toDouble(),
      distanceMeters: (jsonSerialization['distanceMeters'] as num?)?.toDouble(),
      monumentScore: jsonSerialization['monumentScore'] as int?,
      locationScore: jsonSerialization['locationScore'] as int?,
      totalScore: jsonSerialization['totalScore'] as int?,
      isCorrectMonument: jsonSerialization['isCorrectMonument'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isCorrectMonument'],
            ),
      isTimedOut: jsonSerialization['isTimedOut'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isTimedOut']),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int roundId;

  _iq4395q9.StreetViewRound? round;

  int userProfileId;

  _ir2mn8w1.UserProfile? userProfile;

  int? guessedSiteId;

  double? guessedLatitude;

  double? guessedLongitude;

  double? distanceMeters;

  int monumentScore;

  int locationScore;

  int totalScore;

  bool isCorrectMonument;

  bool isTimedOut;

  DateTime submittedAt;

  /// Returns a shallow copy of this [StreetViewGuess]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StreetViewGuess copyWith({
    int? id,
    int? roundId,
    _iq4395q9.StreetViewRound? round = const _UndefinedStreetViewGuess$round(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedStreetViewGuess$userProfile(),
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceMeters,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    DateTime? submittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreetViewGuess',
      if (id != null) 'id': id,
      'roundId': roundId,
      if (round != null) 'round': round?.toJson(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJson(),
      if (guessedSiteId != null) 'guessedSiteId': guessedSiteId,
      if (guessedLatitude != null) 'guessedLatitude': guessedLatitude,
      if (guessedLongitude != null) 'guessedLongitude': guessedLongitude,
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'monumentScore': monumentScore,
      'locationScore': locationScore,
      'totalScore': totalScore,
      'isCorrectMonument': isCorrectMonument,
      'isTimedOut': isTimedOut,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreetViewGuess',
      if (id != null) 'id': id,
      'roundId': roundId,
      if (round != null) 'round': round?.toJsonForProtocol(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJsonForProtocol(),
      if (guessedSiteId != null) 'guessedSiteId': guessedSiteId,
      if (guessedLatitude != null) 'guessedLatitude': guessedLatitude,
      if (guessedLongitude != null) 'guessedLongitude': guessedLongitude,
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'monumentScore': monumentScore,
      'locationScore': locationScore,
      'totalScore': totalScore,
      'isCorrectMonument': isCorrectMonument,
      'isTimedOut': isTimedOut,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStreetViewGuess$round extends _isc.UndefinedSentinel
    implements _iq4395q9.StreetViewRound {
  const _UndefinedStreetViewGuess$round();
}

class _UndefinedStreetViewGuess$userProfile extends _isc.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedStreetViewGuess$userProfile();
}

class _StreetViewGuessImpl extends StreetViewGuess {
  _StreetViewGuessImpl({
    int? id,
    required int roundId,
    _iq4395q9.StreetViewRound? round,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceMeters,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    DateTime? submittedAt,
  }) : super._(
         id: id,
         roundId: roundId,
         round: round,
         userProfileId: userProfileId,
         userProfile: userProfile,
         guessedSiteId: guessedSiteId,
         guessedLatitude: guessedLatitude,
         guessedLongitude: guessedLongitude,
         distanceMeters: distanceMeters,
         monumentScore: monumentScore,
         locationScore: locationScore,
         totalScore: totalScore,
         isCorrectMonument: isCorrectMonument,
         isTimedOut: isTimedOut,
         submittedAt: submittedAt,
       );

  /// Returns a shallow copy of this [StreetViewGuess]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StreetViewGuess copyWith({
    Object? id = _Undefined,
    int? roundId,
    _iq4395q9.StreetViewRound? round = const _UndefinedStreetViewGuess$round(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedStreetViewGuess$userProfile(),
    Object? guessedSiteId = _Undefined,
    Object? guessedLatitude = _Undefined,
    Object? guessedLongitude = _Undefined,
    Object? distanceMeters = _Undefined,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    DateTime? submittedAt,
  }) {
    return StreetViewGuess(
      id: id is int? ? id : this.id,
      roundId: roundId ?? this.roundId,
      round: round is _isc.UndefinedSentinel ? this.round?.copyWith() : round,
      userProfileId: userProfileId ?? this.userProfileId,
      userProfile: userProfile is _isc.UndefinedSentinel
          ? this.userProfile?.copyWith()
          : userProfile,
      guessedSiteId: guessedSiteId is int? ? guessedSiteId : this.guessedSiteId,
      guessedLatitude: guessedLatitude is double?
          ? guessedLatitude
          : this.guessedLatitude,
      guessedLongitude: guessedLongitude is double?
          ? guessedLongitude
          : this.guessedLongitude,
      distanceMeters: distanceMeters is double?
          ? distanceMeters
          : this.distanceMeters,
      monumentScore: monumentScore ?? this.monumentScore,
      locationScore: locationScore ?? this.locationScore,
      totalScore: totalScore ?? this.totalScore,
      isCorrectMonument: isCorrectMonument ?? this.isCorrectMonument,
      isTimedOut: isTimedOut ?? this.isTimedOut,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}
