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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'expedition_member_role.dart' as _iqkp3zri;

/// Public-safe expedition member summary (omits authUserId and private fields).
abstract class ExpeditionMemberInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpeditionMemberInfo._({
    required this.id,
    required this.expeditionId,
    required this.userProfileId,
    required this.username,
    required this.displayName,
    this.avatarStoragePath,
    required this.role,
    required this.isActive,
    required this.score,
    required this.joinedAt,
  });

  factory ExpeditionMemberInfo({
    required int id,
    required int expeditionId,
    required int userProfileId,
    required String username,
    required String displayName,
    String? avatarStoragePath,
    required _iqkp3zri.ExpeditionMemberRole role,
    required bool isActive,
    required int score,
    required DateTime joinedAt,
  }) = _ExpeditionMemberInfoImpl;

  factory ExpeditionMemberInfo.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ExpeditionMemberInfo(
      id: jsonSerialization['id'] as int,
      expeditionId: jsonSerialization['expeditionId'] as int,
      userProfileId: jsonSerialization['userProfileId'] as int,
      username: jsonSerialization['username'] as String,
      displayName: jsonSerialization['displayName'] as String,
      avatarStoragePath: jsonSerialization['avatarStoragePath'] as String?,
      role: _iqkp3zri.ExpeditionMemberRole.fromJson(
        (jsonSerialization['role'] as String),
      ),
      isActive: _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      score: jsonSerialization['score'] as int,
      joinedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['joinedAt'],
      ),
    );
  }

  int id;

  int expeditionId;

  int userProfileId;

  String username;

  String displayName;

  String? avatarStoragePath;

  _iqkp3zri.ExpeditionMemberRole role;

  bool isActive;

  int score;

  DateTime joinedAt;

  /// Returns a shallow copy of this [ExpeditionMemberInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpeditionMemberInfo copyWith({
    int? id,
    int? expeditionId,
    int? userProfileId,
    String? username,
    String? displayName,
    String? avatarStoragePath,
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionMemberInfo',
      'id': id,
      'expeditionId': expeditionId,
      'userProfileId': userProfileId,
      'username': username,
      'displayName': displayName,
      if (avatarStoragePath != null) 'avatarStoragePath': avatarStoragePath,
      'role': role.toJson(),
      'isActive': isActive,
      'score': score,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionMemberInfo',
      'id': id,
      'expeditionId': expeditionId,
      'userProfileId': userProfileId,
      'username': username,
      'displayName': displayName,
      if (avatarStoragePath != null) 'avatarStoragePath': avatarStoragePath,
      'role': role.toJson(),
      'isActive': isActive,
      'score': score,
      'joinedAt': joinedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExpeditionMemberInfoImpl extends ExpeditionMemberInfo {
  _ExpeditionMemberInfoImpl({
    required int id,
    required int expeditionId,
    required int userProfileId,
    required String username,
    required String displayName,
    String? avatarStoragePath,
    required _iqkp3zri.ExpeditionMemberRole role,
    required bool isActive,
    required int score,
    required DateTime joinedAt,
  }) : super._(
         id: id,
         expeditionId: expeditionId,
         userProfileId: userProfileId,
         username: username,
         displayName: displayName,
         avatarStoragePath: avatarStoragePath,
         role: role,
         isActive: isActive,
         score: score,
         joinedAt: joinedAt,
       );

  /// Returns a shallow copy of this [ExpeditionMemberInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpeditionMemberInfo copyWith({
    int? id,
    int? expeditionId,
    int? userProfileId,
    String? username,
    String? displayName,
    Object? avatarStoragePath = _Undefined,
    _iqkp3zri.ExpeditionMemberRole? role,
    bool? isActive,
    int? score,
    DateTime? joinedAt,
  }) {
    return ExpeditionMemberInfo(
      id: id ?? this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      userProfileId: userProfileId ?? this.userProfileId,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      avatarStoragePath: avatarStoragePath is String?
          ? avatarStoragePath
          : this.avatarStoragePath,
      role: role ?? this.role,
      isActive: isActive ?? this.isActive,
      score: score ?? this.score,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }
}
