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
import 'user_profile.dart' as _ir2mn8w1;

/// Aggregate player progression, XP, ranks, achievements, and site titles.
abstract class PlayerProgress
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlayerProgress._({
    this.id,
    required this.userProfileId,
    this.userProfile,
    int? totalXp,
    int? level,
    String? rankTitle,
    this.selectedTitle,
    String? unlockedTitlesJson,
    int? sitesDiscoveredCount,
    int? challengesCompletedCount,
    int? expeditionsCompletedCount,
    String? achievementsJson,
    String? siteTitlesJson,
    this.lastActivityAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : totalXp = totalXp ?? 0,
       level = level ?? 1,
       rankTitle = rankTitle ?? 'Novice Explorer',
       unlockedTitlesJson = unlockedTitlesJson ?? '["Novice Explorer"]',
       sitesDiscoveredCount = sitesDiscoveredCount ?? 0,
       challengesCompletedCount = challengesCompletedCount ?? 0,
       expeditionsCompletedCount = expeditionsCompletedCount ?? 0,
       achievementsJson = achievementsJson ?? '[]',
       siteTitlesJson = siteTitlesJson ?? '{}',
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory PlayerProgress({
    int? id,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? totalXp,
    int? level,
    String? rankTitle,
    String? selectedTitle,
    String? unlockedTitlesJson,
    int? sitesDiscoveredCount,
    int? challengesCompletedCount,
    int? expeditionsCompletedCount,
    String? achievementsJson,
    String? siteTitlesJson,
    DateTime? lastActivityAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _PlayerProgressImpl;

  factory PlayerProgress.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlayerProgress(
      id: jsonSerialization['id'] as int?,
      userProfileId: jsonSerialization['userProfileId'] as int,
      userProfile: jsonSerialization['userProfile'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ir2mn8w1.UserProfile>(
              jsonSerialization['userProfile'],
            ),
      totalXp: jsonSerialization['totalXp'] as int?,
      level: jsonSerialization['level'] as int?,
      rankTitle: jsonSerialization['rankTitle'] as String?,
      selectedTitle: jsonSerialization['selectedTitle'] as String?,
      unlockedTitlesJson: jsonSerialization['unlockedTitlesJson'] as String?,
      sitesDiscoveredCount: jsonSerialization['sitesDiscoveredCount'] as int?,
      challengesCompletedCount:
          jsonSerialization['challengesCompletedCount'] as int?,
      expeditionsCompletedCount:
          jsonSerialization['expeditionsCompletedCount'] as int?,
      achievementsJson: jsonSerialization['achievementsJson'] as String?,
      siteTitlesJson: jsonSerialization['siteTitlesJson'] as String?,
      lastActivityAt: jsonSerialization['lastActivityAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastActivityAt'],
            ),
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

  int userProfileId;

  /// Owner user profile (1:1).
  _ir2mn8w1.UserProfile? userProfile;

  /// Total accumulated experience points.
  int totalXp;

  /// Current player level derived from XP.
  int level;

  /// Current rank title (e.g., Novice Explorer, Heritage Chronicler).
  String rankTitle;

  /// Active player-selected display title.
  String? selectedTitle;

  /// JSON-encoded array of unlocked title names.
  String unlockedTitlesJson;

  /// Total distinct heritage sites discovered.
  int sitesDiscoveredCount;

  /// Total approved challenges completed.
  int challengesCompletedCount;

  /// Total expeditions completed.
  int expeditionsCompletedCount;

  /// JSON-encoded array of earned achievement IDs/objects.
  String achievementsJson;

  /// JSON-encoded map of siteId to earned site-specific title.
  String siteTitlesJson;

  /// Timestamp of most recent progress activity.
  DateTime? lastActivityAt;

  /// Creation timestamp.
  DateTime createdAt;

  /// Last update timestamp.
  DateTime updatedAt;

  /// Returns a shallow copy of this [PlayerProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlayerProgress copyWith({
    int? id,
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedPlayerProgress$userProfile(),
    int? totalXp,
    int? level,
    String? rankTitle,
    String? selectedTitle,
    String? unlockedTitlesJson,
    int? sitesDiscoveredCount,
    int? challengesCompletedCount,
    int? expeditionsCompletedCount,
    String? achievementsJson,
    String? siteTitlesJson,
    DateTime? lastActivityAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlayerProgress',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJson(),
      'totalXp': totalXp,
      'level': level,
      'rankTitle': rankTitle,
      if (selectedTitle != null) 'selectedTitle': selectedTitle,
      'unlockedTitlesJson': unlockedTitlesJson,
      'sitesDiscoveredCount': sitesDiscoveredCount,
      'challengesCompletedCount': challengesCompletedCount,
      'expeditionsCompletedCount': expeditionsCompletedCount,
      'achievementsJson': achievementsJson,
      'siteTitlesJson': siteTitlesJson,
      if (lastActivityAt != null) 'lastActivityAt': lastActivityAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlayerProgress',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      if (userProfile != null) 'userProfile': userProfile?.toJsonForProtocol(),
      'totalXp': totalXp,
      'level': level,
      'rankTitle': rankTitle,
      if (selectedTitle != null) 'selectedTitle': selectedTitle,
      'unlockedTitlesJson': unlockedTitlesJson,
      'sitesDiscoveredCount': sitesDiscoveredCount,
      'challengesCompletedCount': challengesCompletedCount,
      'expeditionsCompletedCount': expeditionsCompletedCount,
      'achievementsJson': achievementsJson,
      'siteTitlesJson': siteTitlesJson,
      if (lastActivityAt != null) 'lastActivityAt': lastActivityAt?.toJson(),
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

class _UndefinedPlayerProgress$userProfile extends _isc.UndefinedSentinel
    implements _ir2mn8w1.UserProfile {
  const _UndefinedPlayerProgress$userProfile();
}

class _PlayerProgressImpl extends PlayerProgress {
  _PlayerProgressImpl({
    int? id,
    required int userProfileId,
    _ir2mn8w1.UserProfile? userProfile,
    int? totalXp,
    int? level,
    String? rankTitle,
    String? selectedTitle,
    String? unlockedTitlesJson,
    int? sitesDiscoveredCount,
    int? challengesCompletedCount,
    int? expeditionsCompletedCount,
    String? achievementsJson,
    String? siteTitlesJson,
    DateTime? lastActivityAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userProfileId: userProfileId,
         userProfile: userProfile,
         totalXp: totalXp,
         level: level,
         rankTitle: rankTitle,
         selectedTitle: selectedTitle,
         unlockedTitlesJson: unlockedTitlesJson,
         sitesDiscoveredCount: sitesDiscoveredCount,
         challengesCompletedCount: challengesCompletedCount,
         expeditionsCompletedCount: expeditionsCompletedCount,
         achievementsJson: achievementsJson,
         siteTitlesJson: siteTitlesJson,
         lastActivityAt: lastActivityAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PlayerProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlayerProgress copyWith({
    Object? id = _Undefined,
    int? userProfileId,
    _ir2mn8w1.UserProfile? userProfile =
        const _UndefinedPlayerProgress$userProfile(),
    int? totalXp,
    int? level,
    String? rankTitle,
    Object? selectedTitle = _Undefined,
    String? unlockedTitlesJson,
    int? sitesDiscoveredCount,
    int? challengesCompletedCount,
    int? expeditionsCompletedCount,
    String? achievementsJson,
    String? siteTitlesJson,
    DateTime? lastActivityAt = const _isc.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PlayerProgress(
      id: id is int? ? id : this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      userProfile: userProfile is _isc.UndefinedSentinel
          ? this.userProfile?.copyWith()
          : userProfile,
      totalXp: totalXp ?? this.totalXp,
      level: level ?? this.level,
      rankTitle: rankTitle ?? this.rankTitle,
      selectedTitle: selectedTitle is String?
          ? selectedTitle
          : this.selectedTitle,
      unlockedTitlesJson: unlockedTitlesJson ?? this.unlockedTitlesJson,
      sitesDiscoveredCount: sitesDiscoveredCount ?? this.sitesDiscoveredCount,
      challengesCompletedCount:
          challengesCompletedCount ?? this.challengesCompletedCount,
      expeditionsCompletedCount:
          expeditionsCompletedCount ?? this.expeditionsCompletedCount,
      achievementsJson: achievementsJson ?? this.achievementsJson,
      siteTitlesJson: siteTitlesJson ?? this.siteTitlesJson,
      lastActivityAt: lastActivityAt is _isc.UndefinedSentinel
          ? this.lastActivityAt
          : lastActivityAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
