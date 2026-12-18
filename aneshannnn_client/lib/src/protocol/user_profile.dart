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

/// Application-level player profile linked 1:1 to Serverpod auth core user.
abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProfile._({
    this.id,
    required this.authUserId,
    required this.username,
    required this.displayName,
    this.avatarStoragePath,
    this.bio,
    String? preferredLanguage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : preferredLanguage = preferredLanguage ?? 'en',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory UserProfile({
    int? id,
    required _isc.UuidValue authUserId,
    required String username,
    required String displayName,
    String? avatarStoragePath,
    String? bio,
    String? preferredLanguage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      username: jsonSerialization['username'] as String,
      displayName: jsonSerialization['displayName'] as String,
      avatarStoragePath: jsonSerialization['avatarStoragePath'] as String?,
      bio: jsonSerialization['bio'] as String?,
      preferredLanguage: jsonSerialization['preferredLanguage'] as String?,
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

  /// Auth core user ID from serverpod_auth_core_user.
  _isc.UuidValue authUserId;

  /// Unique public username.
  String username;

  /// Display name shown in expeditions and leaderboards.
  String displayName;

  /// Object storage reference path for avatar image (never raw bytes).
  String? avatarStoragePath;

  /// Optional short explorer biography.
  String? bio;

  /// Preferred UI and narration language code.
  String preferredLanguage;

  /// Creation timestamp.
  DateTime createdAt;

  /// Last update timestamp.
  DateTime updatedAt;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    String? username,
    String? displayName,
    String? avatarStoragePath,
    String? bio,
    String? preferredLanguage,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'username': username,
      'displayName': displayName,
      if (avatarStoragePath != null) 'avatarStoragePath': avatarStoragePath,
      if (bio != null) 'bio': bio,
      'preferredLanguage': preferredLanguage,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'username': username,
      'displayName': displayName,
      if (avatarStoragePath != null) 'avatarStoragePath': avatarStoragePath,
      if (bio != null) 'bio': bio,
      'preferredLanguage': preferredLanguage,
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

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    required String username,
    required String displayName,
    String? avatarStoragePath,
    String? bio,
    String? preferredLanguage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         username: username,
         displayName: displayName,
         avatarStoragePath: avatarStoragePath,
         bio: bio,
         preferredLanguage: preferredLanguage,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    String? username,
    String? displayName,
    Object? avatarStoragePath = _Undefined,
    Object? bio = _Undefined,
    String? preferredLanguage,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      avatarStoragePath: avatarStoragePath is String?
          ? avatarStoragePath
          : this.avatarStoragePath,
      bio: bio is String? ? bio : this.bio,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
