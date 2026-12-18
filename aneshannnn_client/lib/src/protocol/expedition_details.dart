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
import 'expedition_destination_info.dart' as _iy43tqgd;
import 'expedition_member_info.dart' as _ix2rr2h6;
import 'expedition_state.dart' as _ihca4gz3;

/// Expedition details bundled with current member list, itinerary, and state.
abstract class ExpeditionDetails
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpeditionDetails._({
    required this.expedition,
    required this.members,
    this.destinations,
    this.gameState,
  });

  factory ExpeditionDetails({
    required _ik2td68k.Expedition expedition,
    required List<_ix2rr2h6.ExpeditionMemberInfo> members,
    List<_iy43tqgd.ExpeditionDestinationInfo>? destinations,
    _ihca4gz3.ExpeditionState? gameState,
  }) = _ExpeditionDetailsImpl;

  factory ExpeditionDetails.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExpeditionDetails(
      expedition: _i5wq0b4s.Protocol().deserialize<_ik2td68k.Expedition>(
        jsonSerialization['expedition'],
      ),
      members: _i5wq0b4s.Protocol()
          .deserialize<List<_ix2rr2h6.ExpeditionMemberInfo>>(
            jsonSerialization['members'],
          ),
      destinations: jsonSerialization['destinations'] == null
          ? null
          : _i5wq0b4s.Protocol()
                .deserialize<List<_iy43tqgd.ExpeditionDestinationInfo>>(
                  jsonSerialization['destinations'],
                ),
      gameState: jsonSerialization['gameState'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_ihca4gz3.ExpeditionState>(
              jsonSerialization['gameState'],
            ),
    );
  }

  _ik2td68k.Expedition expedition;

  List<_ix2rr2h6.ExpeditionMemberInfo> members;

  List<_iy43tqgd.ExpeditionDestinationInfo>? destinations;

  _ihca4gz3.ExpeditionState? gameState;

  /// Returns a shallow copy of this [ExpeditionDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpeditionDetails copyWith({
    _ik2td68k.Expedition? expedition,
    List<_ix2rr2h6.ExpeditionMemberInfo>? members,
    List<_iy43tqgd.ExpeditionDestinationInfo>? destinations =
        const _isc.$UndefinedList<_iy43tqgd.ExpeditionDestinationInfo>(),
    _ihca4gz3.ExpeditionState? gameState =
        const _UndefinedExpeditionDetails$gameState(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionDetails',
      'expedition': expedition.toJson(),
      'members': members.toJson(valueToJson: (v) => v.toJson()),
      if (destinations != null)
        'destinations': destinations?.toJson(valueToJson: (v) => v.toJson()),
      if (gameState != null) 'gameState': gameState?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionDetails',
      'expedition': expedition.toJsonForProtocol(),
      'members': members.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (destinations != null)
        'destinations': destinations?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (gameState != null) 'gameState': gameState?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedExpeditionDetails$gameState extends _isc.UndefinedSentinel
    implements _ihca4gz3.ExpeditionState {
  const _UndefinedExpeditionDetails$gameState();
}

class _ExpeditionDetailsImpl extends ExpeditionDetails {
  _ExpeditionDetailsImpl({
    required _ik2td68k.Expedition expedition,
    required List<_ix2rr2h6.ExpeditionMemberInfo> members,
    List<_iy43tqgd.ExpeditionDestinationInfo>? destinations,
    _ihca4gz3.ExpeditionState? gameState,
  }) : super._(
         expedition: expedition,
         members: members,
         destinations: destinations,
         gameState: gameState,
       );

  /// Returns a shallow copy of this [ExpeditionDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpeditionDetails copyWith({
    _ik2td68k.Expedition? expedition,
    List<_ix2rr2h6.ExpeditionMemberInfo>? members,
    List<_iy43tqgd.ExpeditionDestinationInfo>? destinations =
        const _isc.$UndefinedList<_iy43tqgd.ExpeditionDestinationInfo>(),
    _ihca4gz3.ExpeditionState? gameState =
        const _UndefinedExpeditionDetails$gameState(),
  }) {
    return ExpeditionDetails(
      expedition: expedition ?? this.expedition.copyWith(),
      members: members ?? this.members.map((e0) => e0.copyWith()).toList(),
      destinations: destinations is _isc.UndefinedSentinel
          ? this.destinations?.map((e0) => e0.copyWith()).toList()
          : destinations,
      gameState: gameState is _isc.UndefinedSentinel
          ? this.gameState?.copyWith()
          : gameState,
    );
  }
}
