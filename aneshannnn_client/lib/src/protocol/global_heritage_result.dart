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
import 'heritage_cluster.dart' as _ihit256h;
import 'heritage_site.dart' as _imovpp2i;

/// Clustered or paginated global heritage map query result.
abstract class GlobalHeritageResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GlobalHeritageResult._({
    required this.sites,
    required this.clusters,
    required this.totalCount,
  });

  factory GlobalHeritageResult({
    required List<_imovpp2i.HeritageSite> sites,
    required List<_ihit256h.HeritageCluster> clusters,
    required int totalCount,
  }) = _GlobalHeritageResultImpl;

  factory GlobalHeritageResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return GlobalHeritageResult(
      sites: _i5wq0b4s.Protocol().deserialize<List<_imovpp2i.HeritageSite>>(
        jsonSerialization['sites'],
      ),
      clusters: _i5wq0b4s.Protocol()
          .deserialize<List<_ihit256h.HeritageCluster>>(
            jsonSerialization['clusters'],
          ),
      totalCount: jsonSerialization['totalCount'] as int,
    );
  }

  /// Individual heritage sites (returned when zoomed in or searching).
  List<_imovpp2i.HeritageSite> sites;

  /// Geographic clusters (returned at low zoom levels).
  List<_ihit256h.HeritageCluster> clusters;

  /// Total matching records before pagination.
  int totalCount;

  /// Returns a shallow copy of this [GlobalHeritageResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GlobalHeritageResult copyWith({
    List<_imovpp2i.HeritageSite>? sites,
    List<_ihit256h.HeritageCluster>? clusters,
    int? totalCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GlobalHeritageResult',
      'sites': sites.toJson(valueToJson: (v) => v.toJson()),
      'clusters': clusters.toJson(valueToJson: (v) => v.toJson()),
      'totalCount': totalCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GlobalHeritageResult',
      'sites': sites.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'clusters': clusters.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'totalCount': totalCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _GlobalHeritageResultImpl extends GlobalHeritageResult {
  _GlobalHeritageResultImpl({
    required List<_imovpp2i.HeritageSite> sites,
    required List<_ihit256h.HeritageCluster> clusters,
    required int totalCount,
  }) : super._(
         sites: sites,
         clusters: clusters,
         totalCount: totalCount,
       );

  /// Returns a shallow copy of this [GlobalHeritageResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GlobalHeritageResult copyWith({
    List<_imovpp2i.HeritageSite>? sites,
    List<_ihit256h.HeritageCluster>? clusters,
    int? totalCount,
  }) {
    return GlobalHeritageResult(
      sites: sites ?? this.sites.map((e0) => e0.copyWith()).toList(),
      clusters: clusters ?? this.clusters.map((e0) => e0.copyWith()).toList(),
      totalCount: totalCount ?? this.totalCount,
    );
  }
}
