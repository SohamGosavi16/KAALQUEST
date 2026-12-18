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
import 'heritage_site.dart' as _imovpp2i;

/// A heritage site paired with its computed distance from the query coordinate.
abstract class NearbyHeritageSite
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NearbyHeritageSite._({
    required this.site,
    required this.distanceMeters,
  });

  factory NearbyHeritageSite({
    required _imovpp2i.HeritageSite site,
    required double distanceMeters,
  }) = _NearbyHeritageSiteImpl;

  factory NearbyHeritageSite.fromJson(Map<String, dynamic> jsonSerialization) {
    return NearbyHeritageSite(
      site: _i5wq0b4s.Protocol().deserialize<_imovpp2i.HeritageSite>(
        jsonSerialization['site'],
      ),
      distanceMeters: (jsonSerialization['distanceMeters'] as num).toDouble(),
    );
  }

  _imovpp2i.HeritageSite site;

  double distanceMeters;

  /// Returns a shallow copy of this [NearbyHeritageSite]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NearbyHeritageSite copyWith({
    _imovpp2i.HeritageSite? site,
    double? distanceMeters,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NearbyHeritageSite',
      'site': site.toJson(),
      'distanceMeters': distanceMeters,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NearbyHeritageSite',
      'site': site.toJsonForProtocol(),
      'distanceMeters': distanceMeters,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _NearbyHeritageSiteImpl extends NearbyHeritageSite {
  _NearbyHeritageSiteImpl({
    required _imovpp2i.HeritageSite site,
    required double distanceMeters,
  }) : super._(
         site: site,
         distanceMeters: distanceMeters,
       );

  /// Returns a shallow copy of this [NearbyHeritageSite]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NearbyHeritageSite copyWith({
    _imovpp2i.HeritageSite? site,
    double? distanceMeters,
  }) {
    return NearbyHeritageSite(
      site: site ?? this.site.copyWith(),
      distanceMeters: distanceMeters ?? this.distanceMeters,
    );
  }
}
