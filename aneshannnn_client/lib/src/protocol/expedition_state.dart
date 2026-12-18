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
import 'expedition_stage.dart' as _i3354q3s;

/// Server-authoritative shared gameplay state for an expedition.
abstract class ExpeditionState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpeditionState._({
    this.id,
    required this.expeditionId,
    this.expedition,
    _i3354q3s.ExpeditionStage? stage,
    int? currentDestinationIndex,
    this.currentHeritageSiteId,
    this.currentChallengeId,
    int? currentChallengeIndex,
    DateTime? stageStartedAt,
    this.stageDataJson,
    DateTime? updatedAt,
  }) : stage = stage ?? _i3354q3s.ExpeditionStage.lobby,
       currentDestinationIndex = currentDestinationIndex ?? 0,
       currentChallengeIndex = currentChallengeIndex ?? 0,
       stageStartedAt = stageStartedAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ExpeditionState({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    _i3354q3s.ExpeditionStage? stage,
    int? currentDestinationIndex,
    int? currentHeritageSiteId,
    int? currentChallengeId,
    int? currentChallengeIndex,
    DateTime? stageStartedAt,
    String? stageDataJson,
    DateTime? updatedAt,
  }) = _ExpeditionStateImpl;

  factory ExpeditionState.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpeditionState(
      id: jsonSerialization['id'] as int?,
      expeditionId: jsonSerialization['expeditionId'] as int,
      expedition: jsonSerialization['expedition'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ik2td68k.Expedition>(
              jsonSerialization['expedition'],
            ),
      stage: jsonSerialization['stage'] == null
          ? null
          : _i3354q3s.ExpeditionStage.fromJson(
              (jsonSerialization['stage'] as String),
            ),
      currentDestinationIndex:
          jsonSerialization['currentDestinationIndex'] as int?,
      currentHeritageSiteId: jsonSerialization['currentHeritageSiteId'] as int?,
      currentChallengeId: jsonSerialization['currentChallengeId'] as int?,
      currentChallengeIndex: jsonSerialization['currentChallengeIndex'] as int?,
      stageStartedAt: jsonSerialization['stageStartedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['stageStartedAt'],
            ),
      stageDataJson: jsonSerialization['stageDataJson'] as String?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int expeditionId;

  _ik2td68k.Expedition? expedition;

  _i3354q3s.ExpeditionStage stage;

  int currentDestinationIndex;

  int? currentHeritageSiteId;

  int? currentChallengeId;

  int currentChallengeIndex;

  DateTime stageStartedAt;

  String? stageDataJson;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ExpeditionState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpeditionState copyWith({
    int? id,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionState$expedition(),
    _i3354q3s.ExpeditionStage? stage,
    int? currentDestinationIndex,
    int? currentHeritageSiteId,
    int? currentChallengeId,
    int? currentChallengeIndex,
    DateTime? stageStartedAt,
    String? stageDataJson,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionState',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJson(),
      'stage': stage.toJson(),
      'currentDestinationIndex': currentDestinationIndex,
      if (currentHeritageSiteId != null)
        'currentHeritageSiteId': currentHeritageSiteId,
      if (currentChallengeId != null) 'currentChallengeId': currentChallengeId,
      'currentChallengeIndex': currentChallengeIndex,
      'stageStartedAt': stageStartedAt.toJson(),
      if (stageDataJson != null) 'stageDataJson': stageDataJson,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionState',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJsonForProtocol(),
      'stage': stage.toJson(),
      'currentDestinationIndex': currentDestinationIndex,
      if (currentHeritageSiteId != null)
        'currentHeritageSiteId': currentHeritageSiteId,
      if (currentChallengeId != null) 'currentChallengeId': currentChallengeId,
      'currentChallengeIndex': currentChallengeIndex,
      'stageStartedAt': stageStartedAt.toJson(),
      if (stageDataJson != null) 'stageDataJson': stageDataJson,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedExpeditionState$expedition extends _isc.UndefinedSentinel
    implements _ik2td68k.Expedition {
  const _UndefinedExpeditionState$expedition();
}

class _ExpeditionStateImpl extends ExpeditionState {
  _ExpeditionStateImpl({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    _i3354q3s.ExpeditionStage? stage,
    int? currentDestinationIndex,
    int? currentHeritageSiteId,
    int? currentChallengeId,
    int? currentChallengeIndex,
    DateTime? stageStartedAt,
    String? stageDataJson,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         expeditionId: expeditionId,
         expedition: expedition,
         stage: stage,
         currentDestinationIndex: currentDestinationIndex,
         currentHeritageSiteId: currentHeritageSiteId,
         currentChallengeId: currentChallengeId,
         currentChallengeIndex: currentChallengeIndex,
         stageStartedAt: stageStartedAt,
         stageDataJson: stageDataJson,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ExpeditionState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpeditionState copyWith({
    Object? id = _Undefined,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionState$expedition(),
    _i3354q3s.ExpeditionStage? stage,
    int? currentDestinationIndex,
    Object? currentHeritageSiteId = _Undefined,
    Object? currentChallengeId = _Undefined,
    int? currentChallengeIndex,
    DateTime? stageStartedAt,
    Object? stageDataJson = _Undefined,
    DateTime? updatedAt,
  }) {
    return ExpeditionState(
      id: id is int? ? id : this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      expedition: expedition is _isc.UndefinedSentinel
          ? this.expedition?.copyWith()
          : expedition,
      stage: stage ?? this.stage,
      currentDestinationIndex:
          currentDestinationIndex ?? this.currentDestinationIndex,
      currentHeritageSiteId: currentHeritageSiteId is int?
          ? currentHeritageSiteId
          : this.currentHeritageSiteId,
      currentChallengeId: currentChallengeId is int?
          ? currentChallengeId
          : this.currentChallengeId,
      currentChallengeIndex:
          currentChallengeIndex ?? this.currentChallengeIndex,
      stageStartedAt: stageStartedAt ?? this.stageStartedAt,
      stageDataJson: stageDataJson is String?
          ? stageDataJson
          : this.stageDataJson,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
