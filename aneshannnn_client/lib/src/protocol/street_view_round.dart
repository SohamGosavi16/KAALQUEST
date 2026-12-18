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
import 'mystery_location.dart' as _i26ldrnz;
import 'street_view_game.dart' as _iuo6a447;

/// A single round within a StreetViewGame.
abstract class StreetViewRound
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StreetViewRound._({
    this.id,
    required this.gameId,
    this.game,
    required this.roundNumber,
    required this.mysteryLocationId,
    this.mysteryLocation,
    required this.optionSiteIdsJson,
    required this.optionNamesJson,
    DateTime? startedAt,
    required this.expiresAt,
    bool? isLocked,
  }) : startedAt = startedAt ?? DateTime.now(),
       isLocked = isLocked ?? false;

  factory StreetViewRound({
    int? id,
    required int gameId,
    _iuo6a447.StreetViewGame? game,
    required int roundNumber,
    required int mysteryLocationId,
    _i26ldrnz.MysteryLocation? mysteryLocation,
    required String optionSiteIdsJson,
    required String optionNamesJson,
    DateTime? startedAt,
    required DateTime expiresAt,
    bool? isLocked,
  }) = _StreetViewRoundImpl;

  factory StreetViewRound.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreetViewRound(
      id: jsonSerialization['id'] as int?,
      gameId: jsonSerialization['gameId'] as int,
      game: jsonSerialization['game'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_iuo6a447.StreetViewGame>(
              jsonSerialization['game'],
            ),
      roundNumber: jsonSerialization['roundNumber'] as int,
      mysteryLocationId: jsonSerialization['mysteryLocationId'] as int,
      mysteryLocation: jsonSerialization['mysteryLocation'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_i26ldrnz.MysteryLocation>(
              jsonSerialization['mysteryLocation'],
            ),
      optionSiteIdsJson: jsonSerialization['optionSiteIdsJson'] as String,
      optionNamesJson: jsonSerialization['optionNamesJson'] as String,
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      isLocked: jsonSerialization['isLocked'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isLocked']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int gameId;

  _iuo6a447.StreetViewGame? game;

  int roundNumber;

  int mysteryLocationId;

  _i26ldrnz.MysteryLocation? mysteryLocation;

  String optionSiteIdsJson;

  String optionNamesJson;

  DateTime startedAt;

  DateTime expiresAt;

  bool isLocked;

  /// Returns a shallow copy of this [StreetViewRound]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StreetViewRound copyWith({
    int? id,
    int? gameId,
    _iuo6a447.StreetViewGame? game = const _UndefinedStreetViewRound$game(),
    int? roundNumber,
    int? mysteryLocationId,
    _i26ldrnz.MysteryLocation? mysteryLocation =
        const _UndefinedStreetViewRound$mysteryLocation(),
    String? optionSiteIdsJson,
    String? optionNamesJson,
    DateTime? startedAt,
    DateTime? expiresAt,
    bool? isLocked,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreetViewRound',
      if (id != null) 'id': id,
      'gameId': gameId,
      if (game != null) 'game': game?.toJson(),
      'roundNumber': roundNumber,
      'mysteryLocationId': mysteryLocationId,
      if (mysteryLocation != null) 'mysteryLocation': mysteryLocation?.toJson(),
      'optionSiteIdsJson': optionSiteIdsJson,
      'optionNamesJson': optionNamesJson,
      'startedAt': startedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'isLocked': isLocked,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreetViewRound',
      if (id != null) 'id': id,
      'gameId': gameId,
      if (game != null) 'game': game?.toJsonForProtocol(),
      'roundNumber': roundNumber,
      'mysteryLocationId': mysteryLocationId,
      if (mysteryLocation != null)
        'mysteryLocation': mysteryLocation?.toJsonForProtocol(),
      'optionSiteIdsJson': optionSiteIdsJson,
      'optionNamesJson': optionNamesJson,
      'startedAt': startedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'isLocked': isLocked,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedStreetViewRound$game extends _isc.UndefinedSentinel
    implements _iuo6a447.StreetViewGame {
  const _UndefinedStreetViewRound$game();
}

class _UndefinedStreetViewRound$mysteryLocation extends _isc.UndefinedSentinel
    implements _i26ldrnz.MysteryLocation {
  const _UndefinedStreetViewRound$mysteryLocation();
}

class _StreetViewRoundImpl extends StreetViewRound {
  _StreetViewRoundImpl({
    int? id,
    required int gameId,
    _iuo6a447.StreetViewGame? game,
    required int roundNumber,
    required int mysteryLocationId,
    _i26ldrnz.MysteryLocation? mysteryLocation,
    required String optionSiteIdsJson,
    required String optionNamesJson,
    DateTime? startedAt,
    required DateTime expiresAt,
    bool? isLocked,
  }) : super._(
         id: id,
         gameId: gameId,
         game: game,
         roundNumber: roundNumber,
         mysteryLocationId: mysteryLocationId,
         mysteryLocation: mysteryLocation,
         optionSiteIdsJson: optionSiteIdsJson,
         optionNamesJson: optionNamesJson,
         startedAt: startedAt,
         expiresAt: expiresAt,
         isLocked: isLocked,
       );

  /// Returns a shallow copy of this [StreetViewRound]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StreetViewRound copyWith({
    Object? id = _Undefined,
    int? gameId,
    _iuo6a447.StreetViewGame? game = const _UndefinedStreetViewRound$game(),
    int? roundNumber,
    int? mysteryLocationId,
    _i26ldrnz.MysteryLocation? mysteryLocation =
        const _UndefinedStreetViewRound$mysteryLocation(),
    String? optionSiteIdsJson,
    String? optionNamesJson,
    DateTime? startedAt,
    DateTime? expiresAt,
    bool? isLocked,
  }) {
    return StreetViewRound(
      id: id is int? ? id : this.id,
      gameId: gameId ?? this.gameId,
      game: game is _isc.UndefinedSentinel ? this.game?.copyWith() : game,
      roundNumber: roundNumber ?? this.roundNumber,
      mysteryLocationId: mysteryLocationId ?? this.mysteryLocationId,
      mysteryLocation: mysteryLocation is _isc.UndefinedSentinel
          ? this.mysteryLocation?.copyWith()
          : mysteryLocation,
      optionSiteIdsJson: optionSiteIdsJson ?? this.optionSiteIdsJson,
      optionNamesJson: optionNamesJson ?? this.optionNamesJson,
      startedAt: startedAt ?? this.startedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      isLocked: isLocked ?? this.isLocked,
    );
  }
}
