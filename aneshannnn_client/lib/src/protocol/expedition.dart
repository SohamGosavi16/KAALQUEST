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
import 'expedition_status.dart' as _icnn8fl1;
import 'heritage_site.dart' as _imovpp2i;
import 'user_profile.dart' as _ir2mn8w1;

/// A multiplayer or solo expedition session at a heritage site.
abstract class Expedition
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Expedition._({
    this.id,
    required this.roomCode,
    required this.title,
    required this.heritageSiteId,
    this.heritageSite,
    required this.hostId,
    this.host,
    _icnn8fl1.ExpeditionStatus? status,
    int? maxMembers,
    bool? isPublic,
    this.startedAt,
    this.endedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : status = status ?? _icnn8fl1.ExpeditionStatus.lobby,
       maxMembers = maxMembers ?? 6,
       isPublic = isPublic ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Expedition({
    int? id,
    required String roomCode,
    required String title,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required int hostId,
    _ir2mn8w1.UserProfile? host,
    _icnn8fl1.ExpeditionStatus? status,
    int? maxMembers,
    bool? isPublic,
    DateTime? startedAt,
    DateTime? endedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ExpeditionImpl;

  factory Expedition.fromJson(Map<String, dynamic> jsonSerialization) {
    return Expedition(
      id: jsonSerialization['id'] as int?,
      roomCode: jsonSerialization['roomCode'] as String,
      title: jsonSerialization['title'] as String,
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      heritageSite: jsonSerialization['heritageSite'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_imovpp2i.HeritageSite>(
              jsonSerialization['heritageSite'],
            ),
      hostId: jsonSerialization['hostId'] as int,
      host: jsonSerialization['host'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['host'],
            ),
      status: jsonSerialization['status'] == null
          ? null
          : _icnn8fl1.ExpeditionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      maxMembers: jsonSerialization['maxMembers'] as int?,
      isPublic: jsonSerialization['isPublic'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPublic']),
      startedAt: jsonSerialization['startedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['startedAt']),
      endedAt: jsonSerialization['endedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['endedAt']),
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

  /// Unique room code used by players to join the expedition.
  String roomCode;

  /// Display title for the expedition.
  String title;

  int heritageSiteId;

  /// Target heritage site for this expedition.
  _imovpp2i.HeritageSite? heritageSite;

  int hostId;

  /// UserProfile who hosts and manages this expedition.
  _ir2mn8w1.UserProfile? host;

  /// Current lifecycle status of the expedition.
  _icnn8fl1.ExpeditionStatus status;

  /// Maximum number of concurrent members allowed.
  int maxMembers;

  /// Whether the expedition is discoverable in public lobbies.
  bool isPublic;

  /// Timestamp when the expedition transitioned to active.
  DateTime? startedAt;

  /// Timestamp when the expedition ended.
  DateTime? endedAt;

  /// Creation timestamp.
  DateTime createdAt;

  /// Last update timestamp.
  DateTime updatedAt;

  /// Returns a shallow copy of this [Expedition]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Expedition copyWith({
    int? id,
    String? roomCode,
    String? title,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedExpedition$heritageSite(),
    int? hostId,
    _ir2mn8w1.UserProfile? host = const _UndefinedExpedition$host(),
    _icnn8fl1.ExpeditionStatus? status,
    int? maxMembers,
    bool? isPublic,
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Expedition',
      if (id != null) 'id': id,
      'roomCode': roomCode,
      'title': title,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null) 'heritageSite': heritageSite?.toJson(),
      'hostId': hostId,
      if (host != null) 'host': host?.toJson(),
      'status': status.toJson(),
      'maxMembers': maxMembers,
      'isPublic': isPublic,
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Expedition',
      if (id != null) 'id': id,
      'roomCode': roomCode,
      'title': title,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null)
        'heritageSite': heritageSite?.toJsonForProtocol(),
      'hostId': hostId,
      if (host != null) 'host': host?.toJsonForProtocol(),
      'status': status.toJson(),
      'maxMembers': maxMembers,
      'isPublic': isPublic,
      if (startedAt != null) 'startedAt': startedAt?.toJson(),
      if (endedAt != null) 'endedAt': endedAt?.toJson(),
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

class _UndefinedExpedition$heritageSite extends _isc.UndefinedSentinel
    implements _imovpp2i.HeritageSite {
  const _UndefinedExpedition$heritageSite();
}

class _UndefinedExpedition$host extends _isc.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedExpedition$host();
}

class _ExpeditionImpl extends Expedition {
  _ExpeditionImpl({
    int? id,
    required String roomCode,
    required String title,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required int hostId,
    _ir2mn8w1.UserProfile? host,
    _icnn8fl1.ExpeditionStatus? status,
    int? maxMembers,
    bool? isPublic,
    DateTime? startedAt,
    DateTime? endedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         roomCode: roomCode,
         title: title,
         heritageSiteId: heritageSiteId,
         heritageSite: heritageSite,
         hostId: hostId,
         host: host,
         status: status,
         maxMembers: maxMembers,
         isPublic: isPublic,
         startedAt: startedAt,
         endedAt: endedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Expedition]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Expedition copyWith({
    Object? id = _Undefined,
    String? roomCode,
    String? title,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedExpedition$heritageSite(),
    int? hostId,
    _ir2mn8w1.UserProfile? host = const _UndefinedExpedition$host(),
    _icnn8fl1.ExpeditionStatus? status,
    int? maxMembers,
    bool? isPublic,
    DateTime? startedAt = const _isc.$UndefinedDateTime(),
    DateTime? endedAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Expedition(
      id: id is int? ? id : this.id,
      roomCode: roomCode ?? this.roomCode,
      title: title ?? this.title,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      heritageSite: heritageSite is _isc.UndefinedSentinel
          ? this.heritageSite?.copyWith()
          : heritageSite,
      hostId: hostId ?? this.hostId,
      host: host is _isc.UndefinedSentinel ? this.host?.copyWith() : host,
      status: status ?? this.status,
      maxMembers: maxMembers ?? this.maxMembers,
      isPublic: isPublic ?? this.isPublic,
      startedAt: startedAt is _isc.UndefinedSentinel
          ? this.startedAt
          : startedAt,
      endedAt: endedAt is _isc.UndefinedSentinel ? this.endedAt : endedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
