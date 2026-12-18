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

/// Public-safe leaderboard entry for global, weekly, and party rankings.
abstract class LeaderboardEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LeaderboardEntry._({
    required this.rank,
    required this.userProfileId,
    required this.username,
    required this.displayName,
    required this.selectedTitle,
    required this.totalXp,
    required this.level,
    required this.challengesCompleted,
    required this.expeditionsCompleted,
  });

  factory LeaderboardEntry({
    required int rank,
    required int userProfileId,
    required String username,
    required String displayName,
    required String selectedTitle,
    required int totalXp,
    required int level,
    required int challengesCompleted,
    required int expeditionsCompleted,
  }) = _LeaderboardEntryImpl;

  factory LeaderboardEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return LeaderboardEntry(
      rank: jsonSerialization['rank'] as int,
      userProfileId: jsonSerialization['userProfileId'] as int,
      username: jsonSerialization['username'] as String,
      displayName: jsonSerialization['displayName'] as String,
      selectedTitle: jsonSerialization['selectedTitle'] as String,
      totalXp: jsonSerialization['totalXp'] as int,
      level: jsonSerialization['level'] as int,
      challengesCompleted: jsonSerialization['challengesCompleted'] as int,
      expeditionsCompleted: jsonSerialization['expeditionsCompleted'] as int,
    );
  }

  int rank;

  int userProfileId;

  String username;

  String displayName;

  String selectedTitle;

  int totalXp;

  int level;

  int challengesCompleted;

  int expeditionsCompleted;

  /// Returns a shallow copy of this [LeaderboardEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LeaderboardEntry copyWith({
    int? rank,
    int? userProfileId,
    String? username,
    String? displayName,
    String? selectedTitle,
    int? totalXp,
    int? level,
    int? challengesCompleted,
    int? expeditionsCompleted,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LeaderboardEntry',
      'rank': rank,
      'userProfileId': userProfileId,
      'username': username,
      'displayName': displayName,
      'selectedTitle': selectedTitle,
      'totalXp': totalXp,
      'level': level,
      'challengesCompleted': challengesCompleted,
      'expeditionsCompleted': expeditionsCompleted,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LeaderboardEntry',
      'rank': rank,
      'userProfileId': userProfileId,
      'username': username,
      'displayName': displayName,
      'selectedTitle': selectedTitle,
      'totalXp': totalXp,
      'level': level,
      'challengesCompleted': challengesCompleted,
      'expeditionsCompleted': expeditionsCompleted,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LeaderboardEntryImpl extends LeaderboardEntry {
  _LeaderboardEntryImpl({
    required int rank,
    required int userProfileId,
    required String username,
    required String displayName,
    required String selectedTitle,
    required int totalXp,
    required int level,
    required int challengesCompleted,
    required int expeditionsCompleted,
  }) : super._(
         rank: rank,
         userProfileId: userProfileId,
         username: username,
         displayName: displayName,
         selectedTitle: selectedTitle,
         totalXp: totalXp,
         level: level,
         challengesCompleted: challengesCompleted,
         expeditionsCompleted: expeditionsCompleted,
       );

  /// Returns a shallow copy of this [LeaderboardEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LeaderboardEntry copyWith({
    int? rank,
    int? userProfileId,
    String? username,
    String? displayName,
    String? selectedTitle,
    int? totalXp,
    int? level,
    int? challengesCompleted,
    int? expeditionsCompleted,
  }) {
    return LeaderboardEntry(
      rank: rank ?? this.rank,
      userProfileId: userProfileId ?? this.userProfileId,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      selectedTitle: selectedTitle ?? this.selectedTitle,
      totalXp: totalXp ?? this.totalXp,
      level: level ?? this.level,
      challengesCompleted: challengesCompleted ?? this.challengesCompleted,
      expeditionsCompleted: expeditionsCompleted ?? this.expeditionsCompleted,
    );
  }
}
