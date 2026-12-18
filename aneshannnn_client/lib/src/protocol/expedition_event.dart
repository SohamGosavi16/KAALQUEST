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
import 'expedition_destination_info.dart' as _iy43tqgd;
import 'expedition_event_type.dart' as _ivqum1q1;
import 'expedition_member_info.dart' as _ix2rr2h6;
import 'expedition_state.dart' as _ihca4gz3;
import 'expedition_status.dart' as _icnn8fl1;

/// Real-time event broadcast over Serverpod expedition streams.
abstract class ExpeditionEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpeditionEvent._({
    required this.type,
    required this.expeditionId,
    this.userProfileId,
    this.username,
    this.status,
    this.challengeId,
    this.xpAwarded,
    this.isPresent,
    this.latitude,
    this.longitude,
    this.leaderboard,
    this.destinations,
    this.gameState,
    this.message,
    required this.timestamp,
  });

  factory ExpeditionEvent({
    required _ivqum1q1.ExpeditionEventType type,
    required int expeditionId,
    int? userProfileId,
    String? username,
    _icnn8fl1.ExpeditionStatus? status,
    int? challengeId,
    int? xpAwarded,
    bool? isPresent,
    double? latitude,
    double? longitude,
    List<_ix2rr2h6.ExpeditionMemberInfo>? leaderboard,
    List<_iy43tqgd.ExpeditionDestinationInfo>? destinations,
    _ihca4gz3.ExpeditionState? gameState,
    String? message,
    required DateTime timestamp,
  }) = _ExpeditionEventImpl;

  factory ExpeditionEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpeditionEvent(
      type: _ivqum1q1.ExpeditionEventType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      expeditionId: jsonSerialization['expeditionId'] as int,
      userProfileId: jsonSerialization['userProfileId'] as int?,
      username: jsonSerialization['username'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _icnn8fl1.ExpeditionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      challengeId: jsonSerialization['challengeId'] as int?,
      xpAwarded: jsonSerialization['xpAwarded'] as int?,
      isPresent: jsonSerialization['isPresent'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPresent']),
      latitude: (jsonSerialization['latitude'] as num?)?.toDouble(),
      longitude: (jsonSerialization['longitude'] as num?)?.toDouble(),
      leaderboard: jsonSerialization['leaderboard'] == null
          ? null
          : _i5wq0b4s.Protocol()
                .deserialize<List<_ix2rr2h6.ExpeditionMemberInfo>>(
                  jsonSerialization['leaderboard'],
                ),
      destinations: jsonSerialization['destinations'] == null
          ? null
          : _i5wq0b4s.Protocol()
                .deserialize<List<_iy43tqgd.ExpeditionDestinationInfo>>(
                  jsonSerialization['destinations'],
                ),
      gameState: jsonSerialization['gameState'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ihca4gz3.ExpeditionState>(
              jsonSerialization['gameState'],
            ),
      message: jsonSerialization['message'] as String?,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  _ivqum1q1.ExpeditionEventType type;

  int expeditionId;

  int? userProfileId;

  String? username;

  _icnn8fl1.ExpeditionStatus? status;

  int? challengeId;

  int? xpAwarded;

  bool? isPresent;

  double? latitude;

  double? longitude;

  List<_ix2rr2h6.ExpeditionMemberInfo>? leaderboard;

  List<_iy43tqgd.ExpeditionDestinationInfo>? destinations;

  _ihca4gz3.ExpeditionState? gameState;

  String? message;

  DateTime timestamp;

  /// Returns a shallow copy of this [ExpeditionEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpeditionEvent copyWith({
    _ivqum1q1.ExpeditionEventType? type,
    int? expeditionId,
    int? userProfileId,
    String? username,
    _icnn8fl1.ExpeditionStatus? status,
    int? challengeId,
    int? xpAwarded,
    bool? isPresent,
    double? latitude,
    double? longitude,
    List<_ix2rr2h6.ExpeditionMemberInfo>? leaderboard =
        const _isc.$UndefinedList<_ix2rr2h6.ExpeditionMemberInfo>(),
    List<_iy43tqgd.ExpeditionDestinationInfo>? destinations =
        const _isc.$UndefinedList<_iy43tqgd.ExpeditionDestinationInfo>(),
    _ihca4gz3.ExpeditionState? gameState =
        const _UndefinedExpeditionEvent$gameState(),
    String? message,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionEvent',
      'type': type.toJson(),
      'expeditionId': expeditionId,
      if (userProfileId != null) 'userProfileId': userProfileId,
      if (username != null) 'username': username,
      if (status != null) 'status': status?.toJson(),
      if (challengeId != null) 'challengeId': challengeId,
      if (xpAwarded != null) 'xpAwarded': xpAwarded,
      if (isPresent != null) 'isPresent': isPresent,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (leaderboard != null)
        'leaderboard': leaderboard?.toJson(valueToJson: (v) => v.toJson()),
      if (destinations != null)
        'destinations': destinations?.toJson(valueToJson: (v) => v.toJson()),
      if (gameState != null) 'gameState': gameState?.toJson(),
      if (message != null) 'message': message,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionEvent',
      'type': type.toJson(),
      'expeditionId': expeditionId,
      if (userProfileId != null) 'userProfileId': userProfileId,
      if (username != null) 'username': username,
      if (status != null) 'status': status?.toJson(),
      if (challengeId != null) 'challengeId': challengeId,
      if (xpAwarded != null) 'xpAwarded': xpAwarded,
      if (isPresent != null) 'isPresent': isPresent,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (leaderboard != null)
        'leaderboard': leaderboard?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (destinations != null)
        'destinations': destinations?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (gameState != null) 'gameState': gameState?.toJsonForProtocol(),
      if (message != null) 'message': message,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedExpeditionEvent$gameState extends _isc.UndefinedSentinel
    implements _ihca4gz3.ExpeditionState {
  const _UndefinedExpeditionEvent$gameState();
}

class _ExpeditionEventImpl extends ExpeditionEvent {
  _ExpeditionEventImpl({
    required _ivqum1q1.ExpeditionEventType type,
    required int expeditionId,
    int? userProfileId,
    String? username,
    _icnn8fl1.ExpeditionStatus? status,
    int? challengeId,
    int? xpAwarded,
    bool? isPresent,
    double? latitude,
    double? longitude,
    List<_ix2rr2h6.ExpeditionMemberInfo>? leaderboard,
    List<_iy43tqgd.ExpeditionDestinationInfo>? destinations,
    _ihca4gz3.ExpeditionState? gameState,
    String? message,
    required DateTime timestamp,
  }) : super._(
         type: type,
         expeditionId: expeditionId,
         userProfileId: userProfileId,
         username: username,
         status: status,
         challengeId: challengeId,
         xpAwarded: xpAwarded,
         isPresent: isPresent,
         latitude: latitude,
         longitude: longitude,
         leaderboard: leaderboard,
         destinations: destinations,
         gameState: gameState,
         message: message,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [ExpeditionEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpeditionEvent copyWith({
    _ivqum1q1.ExpeditionEventType? type,
    int? expeditionId,
    Object? userProfileId = _Undefined,
    Object? username = _Undefined,
    Object? status = _Undefined,
    Object? challengeId = _Undefined,
    Object? xpAwarded = _Undefined,
    Object? isPresent = _Undefined,
    Object? latitude = _Undefined,
    Object? longitude = _Undefined,
    List<_ix2rr2h6.ExpeditionMemberInfo>? leaderboard =
        const _isc.$UndefinedList<_ix2rr2h6.ExpeditionMemberInfo>(),
    List<_iy43tqgd.ExpeditionDestinationInfo>? destinations =
        const _isc.$UndefinedList<_iy43tqgd.ExpeditionDestinationInfo>(),
    _ihca4gz3.ExpeditionState? gameState =
        const _UndefinedExpeditionEvent$gameState(),
    Object? message = _Undefined,
    DateTime? timestamp,
  }) {
    return ExpeditionEvent(
      type: type ?? this.type,
      expeditionId: expeditionId ?? this.expeditionId,
      userProfileId: userProfileId is int? ? userProfileId : this.userProfileId,
      username: username is String? ? username : this.username,
      status: status is _icnn8fl1.ExpeditionStatus? ? status : this.status,
      challengeId: challengeId is int? ? challengeId : this.challengeId,
      xpAwarded: xpAwarded is int? ? xpAwarded : this.xpAwarded,
      isPresent: isPresent is bool? ? isPresent : this.isPresent,
      latitude: latitude is double? ? latitude : this.latitude,
      longitude: longitude is double? ? longitude : this.longitude,
      leaderboard: leaderboard is _isc.UndefinedSentinel
          ? this.leaderboard?.map((e0) => e0.copyWith()).toList()
          : leaderboard,
      destinations: destinations is _isc.UndefinedSentinel
          ? this.destinations?.map((e0) => e0.copyWith()).toList()
          : destinations,
      gameState: gameState is _isc.UndefinedSentinel
          ? this.gameState?.copyWith()
          : gameState,
      message: message is String? ? message : this.message,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
