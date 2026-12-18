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

/// Aggregated player statistics and progression summary.
abstract class PlayerStats
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlayerStats._({
    required this.userProfileId,
    required this.username,
    required this.displayName,
    required this.totalXp,
    required this.level,
    required this.rankTitle,
    this.selectedTitle,
    this.unlockedTitlesJson,
    required this.sitesDiscoveredCount,
    required this.challengesCompletedCount,
    required this.expeditionsCompletedCount,
    required this.achievementsJson,
    required this.siteTitlesJson,
    required this.totalSubmissions,
    required this.approvedSubmissions,
  });

  factory PlayerStats({
    required int userProfileId,
    required String username,
    required String displayName,
    required int totalXp,
    required int level,
    required String rankTitle,
    String? selectedTitle,
    String? unlockedTitlesJson,
    required int sitesDiscoveredCount,
    required int challengesCompletedCount,
    required int expeditionsCompletedCount,
    required String achievementsJson,
    required String siteTitlesJson,
    required int totalSubmissions,
    required int approvedSubmissions,
  }) = _PlayerStatsImpl;

  factory PlayerStats.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlayerStats(
      userProfileId: jsonSerialization['userProfileId'] as int,
      username: jsonSerialization['username'] as String,
      displayName: jsonSerialization['displayName'] as String,
      totalXp: jsonSerialization['totalXp'] as int,
      level: jsonSerialization['level'] as int,
      rankTitle: jsonSerialization['rankTitle'] as String,
      selectedTitle: jsonSerialization['selectedTitle'] as String?,
      unlockedTitlesJson: jsonSerialization['unlockedTitlesJson'] as String?,
      sitesDiscoveredCount: jsonSerialization['sitesDiscoveredCount'] as int,
      challengesCompletedCount:
          jsonSerialization['challengesCompletedCount'] as int,
      expeditionsCompletedCount:
          jsonSerialization['expeditionsCompletedCount'] as int,
      achievementsJson: jsonSerialization['achievementsJson'] as String,
      siteTitlesJson: jsonSerialization['siteTitlesJson'] as String,
      totalSubmissions: jsonSerialization['totalSubmissions'] as int,
      approvedSubmissions: jsonSerialization['approvedSubmissions'] as int,
    );
  }

  int userProfileId;

  String username;

  String displayName;

  int totalXp;

  int level;

  String rankTitle;

  String? selectedTitle;

  String? unlockedTitlesJson;

  int sitesDiscoveredCount;

  int challengesCompletedCount;

  int expeditionsCompletedCount;

  String achievementsJson;

  String siteTitlesJson;

  int totalSubmissions;

  int approvedSubmissions;

  /// Returns a shallow copy of this [PlayerStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlayerStats copyWith({
    int? userProfileId,
    String? username,
    String? displayName,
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
    int? totalSubmissions,
    int? approvedSubmissions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlayerStats',
      'userProfileId': userProfileId,
      'username': username,
      'displayName': displayName,
      'totalXp': totalXp,
      'level': level,
      'rankTitle': rankTitle,
      if (selectedTitle != null) 'selectedTitle': selectedTitle,
      if (unlockedTitlesJson != null) 'unlockedTitlesJson': unlockedTitlesJson,
      'sitesDiscoveredCount': sitesDiscoveredCount,
      'challengesCompletedCount': challengesCompletedCount,
      'expeditionsCompletedCount': expeditionsCompletedCount,
      'achievementsJson': achievementsJson,
      'siteTitlesJson': siteTitlesJson,
      'totalSubmissions': totalSubmissions,
      'approvedSubmissions': approvedSubmissions,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlayerStats',
      'userProfileId': userProfileId,
      'username': username,
      'displayName': displayName,
      'totalXp': totalXp,
      'level': level,
      'rankTitle': rankTitle,
      if (selectedTitle != null) 'selectedTitle': selectedTitle,
      if (unlockedTitlesJson != null) 'unlockedTitlesJson': unlockedTitlesJson,
      'sitesDiscoveredCount': sitesDiscoveredCount,
      'challengesCompletedCount': challengesCompletedCount,
      'expeditionsCompletedCount': expeditionsCompletedCount,
      'achievementsJson': achievementsJson,
      'siteTitlesJson': siteTitlesJson,
      'totalSubmissions': totalSubmissions,
      'approvedSubmissions': approvedSubmissions,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PlayerStatsImpl extends PlayerStats {
  _PlayerStatsImpl({
    required int userProfileId,
    required String username,
    required String displayName,
    required int totalXp,
    required int level,
    required String rankTitle,
    String? selectedTitle,
    String? unlockedTitlesJson,
    required int sitesDiscoveredCount,
    required int challengesCompletedCount,
    required int expeditionsCompletedCount,
    required String achievementsJson,
    required String siteTitlesJson,
    required int totalSubmissions,
    required int approvedSubmissions,
  }) : super._(
         userProfileId: userProfileId,
         username: username,
         displayName: displayName,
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
         totalSubmissions: totalSubmissions,
         approvedSubmissions: approvedSubmissions,
       );

  /// Returns a shallow copy of this [PlayerStats]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlayerStats copyWith({
    int? userProfileId,
    String? username,
    String? displayName,
    int? totalXp,
    int? level,
    String? rankTitle,
    Object? selectedTitle = _Undefined,
    Object? unlockedTitlesJson = _Undefined,
    int? sitesDiscoveredCount,
    int? challengesCompletedCount,
    int? expeditionsCompletedCount,
    String? achievementsJson,
    String? siteTitlesJson,
    int? totalSubmissions,
    int? approvedSubmissions,
  }) {
    return PlayerStats(
      userProfileId: userProfileId ?? this.userProfileId,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      totalXp: totalXp ?? this.totalXp,
      level: level ?? this.level,
      rankTitle: rankTitle ?? this.rankTitle,
      selectedTitle: selectedTitle is String?
          ? selectedTitle
          : this.selectedTitle,
      unlockedTitlesJson: unlockedTitlesJson is String?
          ? unlockedTitlesJson
          : this.unlockedTitlesJson,
      sitesDiscoveredCount: sitesDiscoveredCount ?? this.sitesDiscoveredCount,
      challengesCompletedCount:
          challengesCompletedCount ?? this.challengesCompletedCount,
      expeditionsCompletedCount:
          expeditionsCompletedCount ?? this.expeditionsCompletedCount,
      achievementsJson: achievementsJson ?? this.achievementsJson,
      siteTitlesJson: siteTitlesJson ?? this.siteTitlesJson,
      totalSubmissions: totalSubmissions ?? this.totalSubmissions,
      approvedSubmissions: approvedSubmissions ?? this.approvedSubmissions,
    );
  }
}
