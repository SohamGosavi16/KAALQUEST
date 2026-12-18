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

/// Public-safe destination DTO with vote count and thumbnail for expedition lobby.
abstract class ExpeditionDestinationInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ExpeditionDestinationInfo._({
    required this.id,
    required this.expeditionId,
    required this.heritageSiteId,
    required this.siteName,
    required this.city,
    required this.state,
    required this.description,
    this.thumbnailUrl,
    required this.suggestedByProfileId,
    required this.suggestedByUsername,
    required this.isSelected,
    required this.orderIndex,
    required this.voteCount,
    required this.votedByMe,
  });

  factory ExpeditionDestinationInfo({
    required int id,
    required int expeditionId,
    required int heritageSiteId,
    required String siteName,
    required String city,
    required String state,
    required String description,
    String? thumbnailUrl,
    required int suggestedByProfileId,
    required String suggestedByUsername,
    required bool isSelected,
    required int orderIndex,
    required int voteCount,
    required bool votedByMe,
  }) = _ExpeditionDestinationInfoImpl;

  factory ExpeditionDestinationInfo.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ExpeditionDestinationInfo(
      id: jsonSerialization['id'] as int,
      expeditionId: jsonSerialization['expeditionId'] as int,
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      siteName: jsonSerialization['siteName'] as String,
      city: jsonSerialization['city'] as String,
      state: jsonSerialization['state'] as String,
      description: jsonSerialization['description'] as String,
      thumbnailUrl: jsonSerialization['thumbnailUrl'] as String?,
      suggestedByProfileId: jsonSerialization['suggestedByProfileId'] as int,
      suggestedByUsername: jsonSerialization['suggestedByUsername'] as String,
      isSelected: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSelected'],
      ),
      orderIndex: jsonSerialization['orderIndex'] as int,
      voteCount: jsonSerialization['voteCount'] as int,
      votedByMe: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['votedByMe'],
      ),
    );
  }

  int id;

  int expeditionId;

  int heritageSiteId;

  String siteName;

  String city;

  String state;

  String description;

  String? thumbnailUrl;

  int suggestedByProfileId;

  String suggestedByUsername;

  bool isSelected;

  int orderIndex;

  int voteCount;

  bool votedByMe;

  /// Returns a shallow copy of this [ExpeditionDestinationInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ExpeditionDestinationInfo copyWith({
    int? id,
    int? expeditionId,
    int? heritageSiteId,
    String? siteName,
    String? city,
    String? state,
    String? description,
    String? thumbnailUrl,
    int? suggestedByProfileId,
    String? suggestedByUsername,
    bool? isSelected,
    int? orderIndex,
    int? voteCount,
    bool? votedByMe,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExpeditionDestinationInfo',
      'id': id,
      'expeditionId': expeditionId,
      'heritageSiteId': heritageSiteId,
      'siteName': siteName,
      'city': city,
      'state': state,
      'description': description,
      if (thumbnailUrl != null) 'thumbnailUrl': thumbnailUrl,
      'suggestedByProfileId': suggestedByProfileId,
      'suggestedByUsername': suggestedByUsername,
      'isSelected': isSelected,
      'orderIndex': orderIndex,
      'voteCount': voteCount,
      'votedByMe': votedByMe,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ExpeditionDestinationInfo',
      'id': id,
      'expeditionId': expeditionId,
      'heritageSiteId': heritageSiteId,
      'siteName': siteName,
      'city': city,
      'state': state,
      'description': description,
      if (thumbnailUrl != null) 'thumbnailUrl': thumbnailUrl,
      'suggestedByProfileId': suggestedByProfileId,
      'suggestedByUsername': suggestedByUsername,
      'isSelected': isSelected,
      'orderIndex': orderIndex,
      'voteCount': voteCount,
      'votedByMe': votedByMe,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExpeditionDestinationInfoImpl extends ExpeditionDestinationInfo {
  _ExpeditionDestinationInfoImpl({
    required int id,
    required int expeditionId,
    required int heritageSiteId,
    required String siteName,
    required String city,
    required String state,
    required String description,
    String? thumbnailUrl,
    required int suggestedByProfileId,
    required String suggestedByUsername,
    required bool isSelected,
    required int orderIndex,
    required int voteCount,
    required bool votedByMe,
  }) : super._(
         id: id,
         expeditionId: expeditionId,
         heritageSiteId: heritageSiteId,
         siteName: siteName,
         city: city,
         state: state,
         description: description,
         thumbnailUrl: thumbnailUrl,
         suggestedByProfileId: suggestedByProfileId,
         suggestedByUsername: suggestedByUsername,
         isSelected: isSelected,
         orderIndex: orderIndex,
         voteCount: voteCount,
         votedByMe: votedByMe,
       );

  /// Returns a shallow copy of this [ExpeditionDestinationInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ExpeditionDestinationInfo copyWith({
    int? id,
    int? expeditionId,
    int? heritageSiteId,
    String? siteName,
    String? city,
    String? state,
    String? description,
    Object? thumbnailUrl = _Undefined,
    int? suggestedByProfileId,
    String? suggestedByUsername,
    bool? isSelected,
    int? orderIndex,
    int? voteCount,
    bool? votedByMe,
  }) {
    return ExpeditionDestinationInfo(
      id: id ?? this.id,
      expeditionId: expeditionId ?? this.expeditionId,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      siteName: siteName ?? this.siteName,
      city: city ?? this.city,
      state: state ?? this.state,
      description: description ?? this.description,
      thumbnailUrl: thumbnailUrl is String? ? thumbnailUrl : this.thumbnailUrl,
      suggestedByProfileId: suggestedByProfileId ?? this.suggestedByProfileId,
      suggestedByUsername: suggestedByUsername ?? this.suggestedByUsername,
      isSelected: isSelected ?? this.isSelected,
      orderIndex: orderIndex ?? this.orderIndex,
      voteCount: voteCount ?? this.voteCount,
      votedByMe: votedByMe ?? this.votedByMe,
    );
  }
}
