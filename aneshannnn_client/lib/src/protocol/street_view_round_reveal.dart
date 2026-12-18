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
import 'street_view_game_result.dart' as _i596af86;

/// Post-submission reveal containing actual location, distance, and score breakdown.
abstract class StreetViewRoundReveal
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StreetViewRoundReveal._({
    required this.roundId,
    required this.gameId,
    required this.roundNumber,
    required this.correctSiteId,
    required this.correctSiteName,
    required this.actualLatitude,
    required this.actualLongitude,
    this.guessedSiteId,
    this.guessedLatitude,
    this.guessedLongitude,
    this.distanceMeters,
    required this.monumentScore,
    required this.locationScore,
    required this.totalScore,
    required this.isCorrectMonument,
    required this.isTimedOut,
    required this.gameCompleted,
    this.finalResult,
  });

  factory StreetViewRoundReveal({
    required int roundId,
    required int gameId,
    required int roundNumber,
    required int correctSiteId,
    required String correctSiteName,
    required double actualLatitude,
    required double actualLongitude,
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceMeters,
    required int monumentScore,
    required int locationScore,
    required int totalScore,
    required bool isCorrectMonument,
    required bool isTimedOut,
    required bool gameCompleted,
    _i596af86.StreetViewGameResult? finalResult,
  }) = _StreetViewRoundRevealImpl;

  factory StreetViewRoundReveal.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return StreetViewRoundReveal(
      roundId: jsonSerialization['roundId'] as int,
      gameId: jsonSerialization['gameId'] as int,
      roundNumber: jsonSerialization['roundNumber'] as int,
      correctSiteId: jsonSerialization['correctSiteId'] as int,
      correctSiteName: jsonSerialization['correctSiteName'] as String,
      actualLatitude: (jsonSerialization['actualLatitude'] as num).toDouble(),
      actualLongitude: (jsonSerialization['actualLongitude'] as num).toDouble(),
      guessedSiteId: jsonSerialization['guessedSiteId'] as int?,
      guessedLatitude: (jsonSerialization['guessedLatitude'] as num?)
          ?.toDouble(),
      guessedLongitude: (jsonSerialization['guessedLongitude'] as num?)
          ?.toDouble(),
      distanceMeters: (jsonSerialization['distanceMeters'] as num?)?.toDouble(),
      monumentScore: jsonSerialization['monumentScore'] as int,
      locationScore: jsonSerialization['locationScore'] as int,
      totalScore: jsonSerialization['totalScore'] as int,
      isCorrectMonument: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isCorrectMonument'],
      ),
      isTimedOut: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isTimedOut'],
      ),
      gameCompleted: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['gameCompleted'],
      ),
      finalResult: jsonSerialization['finalResult'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_i596af86.StreetViewGameResult>(
              jsonSerialization['finalResult'],
            ),
    );
  }

  int roundId;

  int gameId;

  int roundNumber;

  int correctSiteId;

  String correctSiteName;

  double actualLatitude;

  double actualLongitude;

  int? guessedSiteId;

  double? guessedLatitude;

  double? guessedLongitude;

  double? distanceMeters;

  int monumentScore;

  int locationScore;

  int totalScore;

  bool isCorrectMonument;

  bool isTimedOut;

  bool gameCompleted;

  _i596af86.StreetViewGameResult? finalResult;

  /// Returns a shallow copy of this [StreetViewRoundReveal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StreetViewRoundReveal copyWith({
    int? roundId,
    int? gameId,
    int? roundNumber,
    int? correctSiteId,
    String? correctSiteName,
    double? actualLatitude,
    double? actualLongitude,
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceMeters,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    bool? gameCompleted,
    _i596af86.StreetViewGameResult? finalResult =
        const _UndefinedStreetViewRoundReveal$finalResult(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreetViewRoundReveal',
      'roundId': roundId,
      'gameId': gameId,
      'roundNumber': roundNumber,
      'correctSiteId': correctSiteId,
      'correctSiteName': correctSiteName,
      'actualLatitude': actualLatitude,
      'actualLongitude': actualLongitude,
      if (guessedSiteId != null) 'guessedSiteId': guessedSiteId,
      if (guessedLatitude != null) 'guessedLatitude': guessedLatitude,
      if (guessedLongitude != null) 'guessedLongitude': guessedLongitude,
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'monumentScore': monumentScore,
      'locationScore': locationScore,
      'totalScore': totalScore,
      'isCorrectMonument': isCorrectMonument,
      'isTimedOut': isTimedOut,
      'gameCompleted': gameCompleted,
      if (finalResult != null) 'finalResult': finalResult?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreetViewRoundReveal',
      'roundId': roundId,
      'gameId': gameId,
      'roundNumber': roundNumber,
      'correctSiteId': correctSiteId,
      'correctSiteName': correctSiteName,
      'actualLatitude': actualLatitude,
      'actualLongitude': actualLongitude,
      if (guessedSiteId != null) 'guessedSiteId': guessedSiteId,
      if (guessedLatitude != null) 'guessedLatitude': guessedLatitude,
      if (guessedLongitude != null) 'guessedLongitude': guessedLongitude,
      if (distanceMeters != null) 'distanceMeters': distanceMeters,
      'monumentScore': monumentScore,
      'locationScore': locationScore,
      'totalScore': totalScore,
      'isCorrectMonument': isCorrectMonument,
      'isTimedOut': isTimedOut,
      'gameCompleted': gameCompleted,
      if (finalResult != null) 'finalResult': finalResult?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStreetViewRoundReveal$finalResult extends _isc.UndefinedSentinel
    implements _i596af86.StreetViewGameResult {
  const _UndefinedStreetViewRoundReveal$finalResult();
}

class _StreetViewRoundRevealImpl extends StreetViewRoundReveal {
  _StreetViewRoundRevealImpl({
    required int roundId,
    required int gameId,
    required int roundNumber,
    required int correctSiteId,
    required String correctSiteName,
    required double actualLatitude,
    required double actualLongitude,
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceMeters,
    required int monumentScore,
    required int locationScore,
    required int totalScore,
    required bool isCorrectMonument,
    required bool isTimedOut,
    required bool gameCompleted,
    _i596af86.StreetViewGameResult? finalResult,
  }) : super._(
         roundId: roundId,
         gameId: gameId,
         roundNumber: roundNumber,
         correctSiteId: correctSiteId,
         correctSiteName: correctSiteName,
         actualLatitude: actualLatitude,
         actualLongitude: actualLongitude,
         guessedSiteId: guessedSiteId,
         guessedLatitude: guessedLatitude,
         guessedLongitude: guessedLongitude,
         distanceMeters: distanceMeters,
         monumentScore: monumentScore,
         locationScore: locationScore,
         totalScore: totalScore,
         isCorrectMonument: isCorrectMonument,
         isTimedOut: isTimedOut,
         gameCompleted: gameCompleted,
         finalResult: finalResult,
       );

  /// Returns a shallow copy of this [StreetViewRoundReveal]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StreetViewRoundReveal copyWith({
    int? roundId,
    int? gameId,
    int? roundNumber,
    int? correctSiteId,
    String? correctSiteName,
    double? actualLatitude,
    double? actualLongitude,
    Object? guessedSiteId = _Undefined,
    Object? guessedLatitude = _Undefined,
    Object? guessedLongitude = _Undefined,
    Object? distanceMeters = _Undefined,
    int? monumentScore,
    int? locationScore,
    int? totalScore,
    bool? isCorrectMonument,
    bool? isTimedOut,
    bool? gameCompleted,
    _i596af86.StreetViewGameResult? finalResult =
        const _UndefinedStreetViewRoundReveal$finalResult(),
  }) {
    return StreetViewRoundReveal(
      roundId: roundId ?? this.roundId,
      gameId: gameId ?? this.gameId,
      roundNumber: roundNumber ?? this.roundNumber,
      correctSiteId: correctSiteId ?? this.correctSiteId,
      correctSiteName: correctSiteName ?? this.correctSiteName,
      actualLatitude: actualLatitude ?? this.actualLatitude,
      actualLongitude: actualLongitude ?? this.actualLongitude,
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
      gameCompleted: gameCompleted ?? this.gameCompleted,
      finalResult: finalResult is _isc.UndefinedSentinel
          ? this.finalResult?.copyWith()
          : finalResult,
    );
  }
}
