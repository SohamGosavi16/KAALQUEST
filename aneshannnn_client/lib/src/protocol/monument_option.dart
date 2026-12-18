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

/// Monument choice presented to the player during a Street View round.
abstract class MonumentOption
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MonumentOption._({
    required this.siteId,
    required this.name,
  });

  factory MonumentOption({
    required int siteId,
    required String name,
  }) = _MonumentOptionImpl;

  factory MonumentOption.fromJson(Map<String, dynamic> jsonSerialization) {
    return MonumentOption(
      siteId: jsonSerialization['siteId'] as int,
      name: jsonSerialization['name'] as String,
    );
  }

  int siteId;

  String name;

  /// Returns a shallow copy of this [MonumentOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MonumentOption copyWith({
    int? siteId,
    String? name,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MonumentOption',
      'siteId': siteId,
      'name': name,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MonumentOption',
      'siteId': siteId,
      'name': name,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _MonumentOptionImpl extends MonumentOption {
  _MonumentOptionImpl({
    required int siteId,
    required String name,
  }) : super._(
         siteId: siteId,
         name: name,
       );

  /// Returns a shallow copy of this [MonumentOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MonumentOption copyWith({
    int? siteId,
    String? name,
  }) {
    return MonumentOption(
      siteId: siteId ?? this.siteId,
      name: name ?? this.name,
    );
  }
}
