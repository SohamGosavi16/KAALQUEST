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
import 'expedition_member_role.dart' as _iqkp3zri;
import 'user_profile.dart' as _ir2mn8w1;

/// Membership record linking a player to an expedition.
abstract class ExpeditionMember
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpeditionMember._({
    this.id,
    required this.expeditionId,
    this.expedition,
    required this.userProfileId,
    this.userProfile,
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
    this.leftAt,
  }) : role = role ?? _iqkp3zri.ExpeditionMemberRole.member,
       isActive = isActive ?? true,
       score = score ?? 0,
       joinedAt = joinedAt ?? DateTime.now();

  factory ExpeditionMember({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
    DateTime? leftAt,
  }) = _ExpeditionMemberImpl;

  factory ExpeditionMember.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpeditionMember(
      id: jsonSerialization['id'] as int?,
      expeditionId: jsonSerialization['expeditionId'] as int,
      expedition: jsonSerialization['expedition'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ik2td68k.Expedition>(
              jsonSerialization['expedition'],
            ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      userProfile: jsonSerialization['userProfile'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['userProfile'],
            ),
      role: jsonSerialization['role'] == null
          ? null
          : _iqkp3zri.ExpeditionMemberRole.fromJson(
              (jsonSerialization['role'] as String),
            ),
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      score: jsonSerialization['score'] as int?,
      joinedAt: jsonSerialization['joinedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinedAt']),
      leftAt: jsonSerialization['leftAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['leftAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int expeditionId;

  /// Expedition the player joined.
  _ik2td68k.Expedition? expedition;

  int userProfileId;

  /// Player profile participating in the expedition.
  _ir2mn8w1.UserProfile? userProfile;

  /// Role inside the expedition (host or member).
  _iqkp3zri.ExpeditionMemberRole role;

  /// Whether the player is currently active in the session.
  bool isActive;

  /// Points/XP earned inside this expedition.
  int score;

  /// Timestamp when the player joined.
  DateTime joinedAt;

  /// Timestamp when the player left (if applicable).
  DateTime? leftAt;

  /// Returns a shallow copy of this [ExpeditionMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpeditionMember copyWith({
    int? id,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionMember$expedition(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedExpeditionMember$userProfile(),
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
    DateTime? leftAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionMember',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJson(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJson(),
      'role': role.toJson(),
      'isActive': isActive,
      'score': score,
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionMember',
      if (id != null) 'id': id,
      'expeditionId': expeditionId,
      if (expedition != null) 'expedition': expedition?.toJsonForProtocol(),
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJsonForProtocol(),
      'role': role.toJson(),
      'isActive': isActive,
      'score': score,
      'joinedAt': joinedAt.toJson(),
      if (leftAt != null) 'leftAt': leftAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedExpeditionMember$expedition extends _isc.UndefinedSentinel
    implements _ik2td68k.Expedition {
  const _UndefinedExpeditionMember$expedition();
}

class _UndefinedExpeditionMember$userProfile extends _isc.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedExpeditionMember$userProfile();
}

class _ExpeditionMemberImpl extends ExpeditionMember {
  _ExpeditionMemberImpl({
    int? id,
    required int expeditionId,
    _ik2td68k.Expedition? expedition,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
    DateTime? leftAt,
  }) : super._(
         id: id,
         expeditionId: expeditionId,
         expedition: expedition,
         userProfileId: userProfileId,
         userProfile: userProfile,
         role: role,
         isActive: isActive,
         score: score,
         joinedAt: joinedAt,
         leftAt: leftAt,
       );

  /// Returns a shallow copy of this [ExpeditionMember]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpeditionMember copyWith({
    Object? id = _Undefined,
    int? expeditionId,
    _ik2td68k.Expedition? expedition =
        const _UndefinedExpeditionMember$expedition(),
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedExpeditionMember$userProfile(),
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
    DateTime? leftAt = const _isc.$UndefinedDateTime(),
  }) {
    return ExpeditionMember(
      id: id is int? ? id : this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      expedition: expedition is _isc.UndefinedSentinel
          ? this.expedition?.copyWith()
          : expedition,
      userProfileId: userProfileId ?? this.userProfileId,
      userProfile: userProfile is _isc.UndefinedSentinel
          ? this.userProfile?.copyWith()
          : userProfile,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      score: score ?? this.score,
      joinedAt: joinedAt ?? this.joinedAt,
      leftAt: leftAt is _isc.UndefinedSentinel ? this.leftAt : leftAt,
    );
  }
}
