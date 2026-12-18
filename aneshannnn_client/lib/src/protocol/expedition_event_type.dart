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

enum ExpeditionEventType implements _isc.SerializableModel {
  memberJoined,
  memberLeft,
  presenceChanged,
  locationUpdated,
  statusChanged,
  challengeCompleted,
  leaderboardUpdated,
  itineraryUpdated,
  stageChanged,
  geoGuessSubmitted;

  static ExpeditionEventType fromJson(String name) {
    switch (name) {
      case 'memberJoined':
        return ExpeditionEventType.memberJoined;
      case 'memberLeft':
        return ExpeditionEventType.memberLeft;
      case 'presenceChanged':
        return ExpeditionEventType.presenceChanged;
      case 'locationUpdated':
        return ExpeditionEventType.locationUpdated;
      case 'statusChanged':
        return ExpeditionEventType.statusChanged;
      case 'challengeCompleted':
        return ExpeditionEventType.challengeCompleted;
      case 'leaderboardUpdated':
        return ExpeditionEventType.leaderboardUpdated;
      case 'itineraryUpdated':
        return ExpeditionEventType.itineraryUpdated;
      case 'stageChanged':
        return ExpeditionEventType.stageChanged;
      case 'geoGuessSubmitted':
        return ExpeditionEventType.geoGuessSubmitted;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "ExpeditionEventType"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
