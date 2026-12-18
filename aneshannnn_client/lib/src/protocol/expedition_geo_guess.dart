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
import 'expedition.dart' as _ik2td68k;

/// Player location guess submitted during an expedition's GeoGuessr stage.
abstract class ExpeditionGeoGuess
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpeditionGeoGuess._({
    this.id,
    required this.expeditionId,
    this.expedition,
    required this.heritageSiteId,
    required this.userProfileId,
    required this.username,
    required this.guessedLatitude,
    required this.guessedLongitude,
    required this.distanceKm,
    bool? isCorrect,
    required this.pointsAwarded,
    DateTime? submittedAt,
  }) : isCorrect = isCorrect ?? false,
       submittedAt = submittedAt ?? DateTime.now();

  factory ExpeditionGeoGuess({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int heritageSiteId,
    required int userProfileId,
    required String username,
    required double guessedLatitude,
    required double guessedLongitude,
    required double distanceKm,
    bool? isCorrect,
    required int pointsAwarded,
    DateTime? submittedAt,
  }) = _ExpeditionGeoGuessImpl;

  factory ExpeditionGeoGuess.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpeditionGeoGuess(
      id: jsonSerialization['id'] as int?,
      expeditionId: jsonSerialization['expeditionId'] as int,
      expedition: jsonSerialization['expedition'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ik2td68k.Expedition>(
              jsonSerialization['expedition'],
            ),
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      userProfileId: jsonSerialization['userProfileId'] as int,
      username: jsonSerialization['username'] as String,
      guessedLatitude: (jsonSerialization['guessedLatitude'] as num).toDouble(),
      guessedLongitude: (jsonSerialization['guessedLongitude'] as num)
          .toDouble(),
      distanceKm: (jsonSerialization['distanceKm'] as num).toDouble(),
      isCorrect: jsonSerialization['isCorrect'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isCorrect']),
      pointsAwarded: jsonSerialization['pointsAwarded'] as int,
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

  int expeditionId;

  _ik2td68k.Expedition? expedition;

  int heritageSiteId;

  int userProfileId;

  String username;

  double guessedLatitude;

  double guessedLongitude;

  double distanceKm;

  bool isCorrect;

  int pointsAwarded;

  DateTime submittedAt;

  /// Returns a shallow copy of this [ExpeditionGeoGuess]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpeditionGeoGuess copyWith({
    int? id,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionGeoGuess$expedition(),
    int? heritageSiteId,
    int? userProfileId,
    String? username,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceKm,
    bool? isCorrect,
    int? pointsAwarded,
    DateTime? submittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionGeoGuess',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJson(),
      'heritageSiteId': heritageSiteId,
      'userProfileId': userProfileId,
      'username': username,
      'guessedLatitude': guessedLatitude,
      'guessedLongitude': guessedLongitude,
      'distanceKm': distanceKm,
      'isCorrect': isCorrect,
      'pointsAwarded': pointsAwarded,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionGeoGuess',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJsonForProtocol(),
      'heritageSiteId': heritageSiteId,
      'userProfileId': userProfileId,
      'username': username,
      'guessedLatitude': guessedLatitude,
      'guessedLongitude': guessedLongitude,
      'distanceKm': distanceKm,
      'isCorrect': isCorrect,
      'pointsAwarded': pointsAwarded,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedExpeditionGeoGuess$expedition extends _isc.UndefinedSentinel
    implements _ik2td68k.Expedition {
  const _UndefinedExpeditionGeoGuess$expedition();
}

class _ExpeditionGeoGuessImpl extends ExpeditionGeoGuess {
  _ExpeditionGeoGuessImpl({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int heritageSiteId,
    required int userProfileId,
    required String username,
    required double guessedLatitude,
    required double guessedLongitude,
    required double distanceKm,
    bool? isCorrect,
    required int pointsAwarded,
    DateTime? submittedAt,
  }) : super._(
         id: id,
         expeditionId: expeditionId,
         expedition: expedition,
         heritageSiteId: heritageSiteId,
         userProfileId: userProfileId,
         username: username,
         guessedLatitude: guessedLatitude,
         guessedLongitude: guessedLongitude,
         distanceKm: distanceKm,
         isCorrect: isCorrect,
         pointsAwarded: pointsAwarded,
         submittedAt: submittedAt,
       );

  /// Returns a shallow copy of this [ExpeditionGeoGuess]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpeditionGeoGuess copyWith({
    Object? id = _Undefined,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionGeoGuess$expedition(),
    int? heritageSiteId,
    int? userProfileId,
    String? username,
    double? guessedLatitude,
    double? guessedLongitude,
    double? distanceKm,
    bool? isCorrect,
    int? pointsAwarded,
    DateTime? submittedAt,
  }) {
    return ExpeditionGeoGuess(
      id: id is int? ? id : this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      expedition: expedition is _isc.UndefinedSentinel
          ? this.expedition?.copyWith()
          : expedition,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      userProfileId: userProfileId ?? this.userProfileId,
      username: username ?? this.username,
      guessedLatitude: guessedLatitude ?? this.guessedLatitude,
      guessedLongitude: guessedLongitude ?? this.guessedLongitude,
      distanceKm: distanceKm ?? this.distanceKm,
      isCorrect: isCorrect ?? this.isCorrect,
      pointsAwarded: pointsAwarded ?? this.pointsAwarded,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}
