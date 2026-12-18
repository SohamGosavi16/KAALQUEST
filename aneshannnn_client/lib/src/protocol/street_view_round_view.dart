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
import 'monument_option.dart' as _i4grox4r;

/// Sanitized Street View round view (omits answer and target coordinates).
abstract class StreetViewRoundView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StreetViewRoundView._({
    required this.roundId,
    required this.gameId,
    required this.roundNumber,
    required this.totalRounds,
    this.panoramaId,
    this.imagerySource,
    this.imageUrl,
    this.attribution,
    required this.isPanoramic,
    this.imageryDate,
    required this.isStreetViewVerified,
    required this.options,
    required this.startedAt,
    required this.expiresAt,
    required this.isLocked,
  });

  factory StreetViewRoundView({
    required int roundId,
    required int gameId,
    required int roundNumber,
    required int totalRounds,
    String? panoramaId,
    String? imagerySource,
    String? imageUrl,
    String? attribution,
    required bool isPanoramic,
    String? imageryDate,
    required bool isStreetViewVerified,
    required List<_i4grox4r.MonumentOption> options,
    required DateTime startedAt,
    required DateTime expiresAt,
    required bool isLocked,
  }) = _StreetViewRoundViewImpl;

  factory StreetViewRoundView.fromJson(Map<String, dynamic> jsonSerialization) {
    return StreetViewRoundView(
      roundId: jsonSerialization['roundId'] as int,
      gameId: jsonSerialization['gameId'] as int,
      roundNumber: jsonSerialization['roundNumber'] as int,
      totalRounds: jsonSerialization['totalRounds'] as int,
      panoramaId: jsonSerialization['panoramaId'] as String?,
      imagerySource: jsonSerialization['imagerySource'] as String?,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      attribution: jsonSerialization['attribution'] as String?,
      isPanoramic: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isPanoramic'],
      ),
      imageryDate: jsonSerialization['imageryDate'] as String?,
      isStreetViewVerified: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isStreetViewVerified'],
      ),
      options: _i5wq0b4s.Protocol().deserialize<List<_i4grox4r.MonumentOption>>(
        jsonSerialization['options'],
      ),
      startedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startedAt'],
      ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      isLocked: _isc.BoolJsonExtension.fromJson(jsonSerialization['isLocked']),
    );
  }

  int roundId;

  int gameId;

  int roundNumber;

  int totalRounds;

  String? panoramaId;

  String? imagerySource;

  String? imageUrl;

  String? attribution;

  bool isPanoramic;

  String? imageryDate;

  bool isStreetViewVerified;

  List<_i4grox4r.MonumentOption> options;

  DateTime startedAt;

  DateTime expiresAt;

  bool isLocked;

  /// Returns a shallow copy of this [StreetViewRoundView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StreetViewRoundView copyWith({
    int? roundId,
    int? gameId,
    int? roundNumber,
    int? totalRounds,
    String? panoramaId,
    String? imagerySource,
    String? imageUrl,
    String? attribution,
    bool? isPanoramic,
    String? imageryDate,
    bool? isStreetViewVerified,
    List<_i4grox4r.MonumentOption>? options,
    DateTime? startedAt,
    DateTime? expiresAt,
    bool? isLocked,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StreetViewRoundView',
      'roundId': roundId,
      'gameId': gameId,
      'roundNumber': roundNumber,
      'totalRounds': totalRounds,
      if (panoramaId != null) 'panoramaId': panoramaId,
      if (imagerySource != null) 'imagerySource': imagerySource,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (attribution != null) 'attribution': attribution,
      'isPanoramic': isPanoramic,
      if (imageryDate != null) 'imageryDate': imageryDate,
      'isStreetViewVerified': isStreetViewVerified,
      'options': options.toJson(valueToJson: (v) => v.toJson()),
      'startedAt': startedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'isLocked': isLocked,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StreetViewRoundView',
      'roundId': roundId,
      'gameId': gameId,
      'roundNumber': roundNumber,
      'totalRounds': totalRounds,
      if (panoramaId != null) 'panoramaId': panoramaId,
      if (imagerySource != null) 'imagerySource': imagerySource,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (attribution != null) 'attribution': attribution,
      'isPanoramic': isPanoramic,
      if (imageryDate != null) 'imageryDate': imageryDate,
      'isStreetViewVerified': isStreetViewVerified,
      'options': options.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'startedAt': startedAt.toJson(),
      'expiresAt': expiresAt.toJson(),
      'isLocked': isLocked,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StreetViewRoundViewImpl extends StreetViewRoundView {
  _StreetViewRoundViewImpl({
    required int roundId,
    required int gameId,
    required int roundNumber,
    required int totalRounds,
    String? panoramaId,
    String? imagerySource,
    String? imageUrl,
    String? attribution,
    required bool isPanoramic,
    String? imageryDate,
    required bool isStreetViewVerified,
    required List<_i4grox4r.MonumentOption> options,
    required DateTime startedAt,
    required DateTime expiresAt,
    required bool isLocked,
  }) : super._(
         roundId: roundId,
         gameId: gameId,
         roundNumber: roundNumber,
         totalRounds: totalRounds,
         panoramaId: panoramaId,
         imagerySource: imagerySource,
         imageUrl: imageUrl,
         attribution: attribution,
         isPanoramic: isPanoramic,
         imageryDate: imageryDate,
         isStreetViewVerified: isStreetViewVerified,
         options: options,
         startedAt: startedAt,
         expiresAt: expiresAt,
         isLocked: isLocked,
       );

  /// Returns a shallow copy of this [StreetViewRoundView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StreetViewRoundView copyWith({
    int? roundId,
    int? gameId,
    int? roundNumber,
    int? totalRounds,
    Object? panoramaId = _Undefined,
    Object? imagerySource = _Undefined,
    Object? imageUrl = _Undefined,
    Object? attribution = _Undefined,
    bool? isPanoramic,
    Object? imageryDate = _Undefined,
    bool? isStreetViewVerified,
    List<_i4grox4r.MonumentOption>? options,
    DateTime? startedAt,
    DateTime? expiresAt,
    bool? isLocked,
  }) {
    return StreetViewRoundView(
      roundId: roundId ?? this.roundId,
      gameId: gameId ?? this.gameId,
      roundNumber: roundNumber ?? this.roundNumber,
      totalRounds: totalRounds ?? this.totalRounds,
      panoramaId: panoramaId is String? ? panoramaId : this.panoramaId,
      imagerySource: imagerySource is String?
          ? imagerySource
          : this.imagerySource,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      attribution: attribution is String? ? attribution : this.attribution,
      isPanoramic: isPanoramic ?? this.isPanoramic,
      imageryDate: imageryDate is String? ? imageryDate : this.imageryDate,
      isStreetViewVerified: isStreetViewVerified ?? this.isStreetViewVerified,
      options: options ?? this.options.map((e0) => e0.copyWith()).toList(),
      startedAt: startedAt ?? this.startedAt,
      expiresAt: expiresAt ?? this.expiresAt,
      isLocked: isLocked ?? this.isLocked,
    );
  }
}
