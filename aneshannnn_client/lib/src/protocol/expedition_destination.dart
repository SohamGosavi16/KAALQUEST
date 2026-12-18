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
import 'heritage_site.dart' as _imovpp2i;

/// Suggested, voted, and host-confirmed heritage destination for an expedition.
abstract class ExpeditionDestination
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpeditionDestination._({
    this.id,
    required this.expeditionId,
    this.expedition,
    required this.heritageSiteId,
    this.heritageSite,
    required this.suggestedByProfileId,
    bool? isSelected,
    int? orderIndex,
    String? voterIdsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : isSelected = isSelected ?? false,
       orderIndex = orderIndex ?? 0,
       voterIdsJson = voterIdsJson ?? '[]',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory ExpeditionDestination({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required int suggestedByProfileId,
    bool? isSelected,
    int? orderIndex,
    String? voterIdsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ExpeditionDestinationImpl;

  factory ExpeditionDestination.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ExpeditionDestination(
      id: jsonSerialization['id'] as int?,
      expeditionId: jsonSerialization['expeditionId'] as int,
      expedition: jsonSerialization['expedition'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ik2td68k.Expedition>(
              jsonSerialization['expedition'],
            ),
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      heritageSite: jsonSerialization['heritageSite'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_imovpp2i.HeritageSite>(
              jsonSerialization['heritageSite'],
            ),
      suggestedByProfileId: jsonSerialization['suggestedByProfileId'] as int,
      isSelected: jsonSerialization['isSelected'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSelected']),
      orderIndex: jsonSerialization['orderIndex'] as int?,
      voterIdsJson: jsonSerialization['voterIdsJson'] as String?,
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

  int expeditionId;

  _ik2td68k.Expedition? expedition;

  int heritageSiteId;

  _imovpp2i.HeritageSite? heritageSite;

  int suggestedByProfileId;

  bool isSelected;

  int orderIndex;

  String voterIdsJson;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [ExpeditionDestination]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpeditionDestination copyWith({
    int? id,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionDestination$expedition(),
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedExpeditionDestination$heritageSite(),
    int? suggestedByProfileId,
    bool? isSelected,
    int? orderIndex,
    String? voterIdsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionDestination',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJson(),
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null) 'heritageSite': heritageSite?.toJson(),
      'suggestedByProfileId': suggestedByProfileId,
      'isSelected': isSelected,
      'orderIndex': orderIndex,
      'voterIdsJson': voterIdsJson,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionDestination',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJsonForProtocol(),
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null)
        'heritageSite': heritageSite?.toJsonForProtocol(),
      'suggestedByProfileId': suggestedByProfileId,
      'isSelected': isSelected,
      'orderIndex': orderIndex,
      'voterIdsJson': voterIdsJson,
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

class _UndefinedExpeditionDestination$expedition extends _isc.UndefinedSentinel
    implements _ik2td68k.Expedition {
  const _UndefinedExpeditionDestination$expedition();
}

class _UndefinedExpeditionDestination$heritageSite
    extends _isc.UndefinedSentinel
    implements _imovpp2i.HeritageSite {
  const _UndefinedExpeditionDestination$heritageSite();
}

class _ExpeditionDestinationImpl extends ExpeditionDestination {
  _ExpeditionDestinationImpl({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required int suggestedByProfileId,
    bool? isSelected,
    int? orderIndex,
    String? voterIdsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         expeditionId: expeditionId,
         expedition: expedition,
         heritageSiteId: heritageSiteId,
         heritageSite: heritageSite,
         suggestedByProfileId: suggestedByProfileId,
         isSelected: isSelected,
         orderIndex: orderIndex,
         voterIdsJson: voterIdsJson,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [ExpeditionDestination]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpeditionDestination copyWith({
    Object? id = _Undefined,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionDestination$expedition(),
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedExpeditionDestination$heritageSite(),
    int? suggestedByProfileId,
    bool? isSelected,
    int? orderIndex,
    String? voterIdsJson,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ExpeditionDestination(
      id: id is int? ? id : this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      expedition: expedition is _isc.UndefinedSentinel
          ? this.expedition?.copyWith()
          : expedition,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      heritageSite: heritageSite is _isc.UndefinedSentinel
          ? this.heritageSite?.copyWith()
          : heritageSite,
      suggestedByProfileId: suggestedByProfileId ?? this.suggestedByProfileId,
      isSelected: isSelected ?? this.isSelected,
      orderIndex: orderIndex ?? this.orderIndex,
      voterIdsJson: voterIdsJson ?? this.voterIdsJson,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
