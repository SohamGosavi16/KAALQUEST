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

/// Client-facing exception thrown when a referenced heritage site is missing or inactive.
abstract class HeritageSiteNotFoundException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  HeritageSiteNotFoundException._({
    required this.message,
    required this.heritageSiteId,
  });

  factory HeritageSiteNotFoundException({
    required String message,
    required int heritageSiteId,
  }) = _HeritageSiteNotFoundExceptionImpl;

  factory HeritageSiteNotFoundException.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return HeritageSiteNotFoundException(
      message: jsonSerialization['message'] as String,
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
    );
  }

  String message;

  int heritageSiteId;

  /// Returns a shallow copy of this [HeritageSiteNotFoundException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HeritageSiteNotFoundException copyWith({
    String? message,
    int? heritageSiteId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritageSiteNotFoundException',
      'message': message,
      'heritageSiteId': heritageSiteId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritageSiteNotFoundException',
      'message': message,
      'heritageSiteId': heritageSiteId,
    };
  }

  @override
  String toString() {
    return 'HeritageSiteNotFoundException(message: $message, heritageSiteId: $heritageSiteId)';
  }
}

class _HeritageSiteNotFoundExceptionImpl extends HeritageSiteNotFoundException {
  _HeritageSiteNotFoundExceptionImpl({
    required String message,
    required int heritageSiteId,
  }) : super._(
         message: message,
         heritageSiteId: heritageSiteId,
       );

  /// Returns a shallow copy of this [HeritageSiteNotFoundException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HeritageSiteNotFoundException copyWith({
    String? message,
    int? heritageSiteId,
  }) {
    return HeritageSiteNotFoundException(
      message: message ?? this.message,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
    );
  }
}
