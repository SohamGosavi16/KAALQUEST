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

/// Completed expedition summary for a player's expedition history.
abstract class ExpeditionHistoryEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpeditionHistoryEntry._({
    required this.expeditionId,
    required this.title,
    required this.roomCode,
    required this.sitesVisitedCount,
    required this.siteNames,
    required this.myScore,
    required this.myRank,
    required this.totalMembers,
    required this.geoGuessesCount,
    required this.geoCorrectCount,
    required this.completedAt,
  });

  factory ExpeditionHistoryEntry({
    required int expeditionId,
    required String title,
    required String roomCode,
    required int sitesVisitedCount,
    required List<String> siteNames,
    required int myScore,
    required int myRank,
    required int totalMembers,
    required int geoGuessesCount,
    required int geoCorrectCount,
    required DateTime completedAt,
  }) = _ExpeditionHistoryEntryImpl;

  factory ExpeditionHistoryEntry.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ExpeditionHistoryEntry(
      expeditionId: jsonSerialization['expeditionId'] as int,
      title: jsonSerialization['title'] as String,
      roomCode: jsonSerialization['roomCode'] as String,
      sitesVisitedCount: jsonSerialization['sitesVisitedCount'] as int,
      siteNames: _i5wq0b4s.Protocol().deserialize<List<String>>(
        jsonSerialization['siteNames'],
      ),
      myScore: jsonSerialization['myScore'] as int,
      myRank: jsonSerialization['myRank'] as int,
      totalMembers: jsonSerialization['totalMembers'] as int,
      geoGuessesCount: jsonSerialization['geoGuessesCount'] as int,
      geoCorrectCount: jsonSerialization['geoCorrectCount'] as int,
      completedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['completedAt'],
      ),
    );
  }

  int expeditionId;

  String title;

  String roomCode;

  int sitesVisitedCount;

  List<String> siteNames;

  int myScore;

  int myRank;

  int totalMembers;

  int geoGuessesCount;

  int geoCorrectCount;

  DateTime completedAt;

  /// Returns a shallow copy of this [ExpeditionHistoryEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpeditionHistoryEntry copyWith({
    int? expeditionId,
    String? title,
    String? roomCode,
    int? sitesVisitedCount,
    List<String>? siteNames,
    int? myScore,
    int? myRank,
    int? totalMembers,
    int? geoGuessesCount,
    int? geoCorrectCount,
    DateTime? completedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionHistoryEntry',
      'expeditionId': expeditionId,
      'title': title,
      'roomCode': roomCode,
      'sitesVisitedCount': sitesVisitedCount,
      'siteNames': siteNames.toJson(),
      'myScore': myScore,
      'myRank': myRank,
      'totalMembers': totalMembers,
      'geoGuessesCount': geoGuessesCount,
      'geoCorrectCount': geoCorrectCount,
      'completedAt': completedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionHistoryEntry',
      'expeditionId': expeditionId,
      'title': title,
      'roomCode': roomCode,
      'sitesVisitedCount': sitesVisitedCount,
      'siteNames': siteNames.toJson(),
      'myScore': myScore,
      'myRank': myRank,
      'totalMembers': totalMembers,
      'geoGuessesCount': geoGuessesCount,
      'geoCorrectCount': geoCorrectCount,
      'completedAt': completedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ExpeditionHistoryEntryImpl extends ExpeditionHistoryEntry {
  _ExpeditionHistoryEntryImpl({
    required int expeditionId,
    required String title,
    required String roomCode,
    required int sitesVisitedCount,
    required List<String> siteNames,
    required int myScore,
    required int myRank,
    required int totalMembers,
    required int geoGuessesCount,
    required int geoCorrectCount,
    required DateTime completedAt,
  }) : super._(
         expeditionId: expeditionId,
         title: title,
         roomCode: roomCode,
         sitesVisitedCount: sitesVisitedCount,
         siteNames: siteNames,
         myScore: myScore,
         myRank: myRank,
         totalMembers: totalMembers,
         geoGuessesCount: geoGuessesCount,
         geoCorrectCount: geoCorrectCount,
         completedAt: completedAt,
       );

  /// Returns a shallow copy of this [ExpeditionHistoryEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpeditionHistoryEntry copyWith({
    int? expeditionId,
    String? title,
    String? roomCode,
    int? sitesVisitedCount,
    List<String>? siteNames,
    int? myScore,
    int? myRank,
    int? totalMembers,
    int? geoGuessesCount,
    int? geoCorrectCount,
    DateTime? completedAt,
  }) {
    return ExpeditionHistoryEntry(
      expeditionId: expeditionId ?? this.expeditionId,
      title: title ?? this.title,
      roomCode: roomCode ?? this.roomCode,
      sitesVisitedCount: sitesVisitedCount ?? this.sitesVisitedCount,
      siteNames: siteNames ?? this.siteNames.map((e0) => e0).toList(),
      myScore: myScore ?? this.myScore,
      myRank: myRank ?? this.myRank,
      totalMembers: totalMembers ?? this.totalMembers,
      geoGuessesCount: geoGuessesCount ?? this.geoGuessesCount,
      geoCorrectCount: geoCorrectCount ?? this.geoCorrectCount,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
