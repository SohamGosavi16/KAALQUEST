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

/// Wikimedia Commons monument image with photographer and license attribution.
abstract class HeritageImage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HeritageImage._({
    required this.title,
    required this.thumbnailUrl,
    required this.originalUrl,
    this.description,
    this.photographer,
    required this.licenseName,
    this.licenseUrl,
    required this.commonsPageUrl,
    required this.attributionText,
  });

  factory HeritageImage({
    required String title,
    required String thumbnailUrl,
    required String originalUrl,
    String? description,
    String? photographer,
    required String licenseName,
    String? licenseUrl,
    required String commonsPageUrl,
    required String attributionText,
  }) = _HeritageImageImpl;

  factory HeritageImage.fromJson(Map<String, dynamic> jsonSerialization) {
    return HeritageImage(
      title: jsonSerialization['title'] as String,
      thumbnailUrl: jsonSerialization['thumbnailUrl'] as String,
      originalUrl: jsonSerialization['originalUrl'] as String,
      description: jsonSerialization['description'] as String?,
      photographer: jsonSerialization['photographer'] as String?,
      licenseName: jsonSerialization['licenseName'] as String,
      licenseUrl: jsonSerialization['licenseUrl'] as String?,
      commonsPageUrl: jsonSerialization['commonsPageUrl'] as String,
      attributionText: jsonSerialization['attributionText'] as String,
    );
  }

  String title;

  String thumbnailUrl;

  String originalUrl;

  String? description;

  String? photographer;

  String licenseName;

  String? licenseUrl;

  String commonsPageUrl;

  String attributionText;

  /// Returns a shallow copy of this [HeritageImage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HeritageImage copyWith({
    String? title,
    String? thumbnailUrl,
    String? originalUrl,
    String? description,
    String? photographer,
    String? licenseName,
    String? licenseUrl,
    String? commonsPageUrl,
    String? attributionText,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritageImage',
      'title': title,
      'thumbnailUrl': thumbnailUrl,
      'originalUrl': originalUrl,
      if (description != null) 'description': description,
      if (photographer != null) 'photographer': photographer,
      'licenseName': licenseName,
      if (licenseUrl != null) 'licenseUrl': licenseUrl,
      'commonsPageUrl': commonsPageUrl,
      'attributionText': attributionText,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritageImage',
      'title': title,
      'thumbnailUrl': thumbnailUrl,
      'originalUrl': originalUrl,
      if (description != null) 'description': description,
      if (photographer != null) 'photographer': photographer,
      'licenseName': licenseName,
      if (licenseUrl != null) 'licenseUrl': licenseUrl,
      'commonsPageUrl': commonsPageUrl,
      'attributionText': attributionText,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HeritageImageImpl extends HeritageImage {
  _HeritageImageImpl({
    required String title,
    required String thumbnailUrl,
    required String originalUrl,
    String? description,
    String? photographer,
    required String licenseName,
    String? licenseUrl,
    required String commonsPageUrl,
    required String attributionText,
  }) : super._(
         title: title,
         thumbnailUrl: thumbnailUrl,
         originalUrl: originalUrl,
         description: description,
         photographer: photographer,
         licenseName: licenseName,
         licenseUrl: licenseUrl,
         commonsPageUrl: commonsPageUrl,
         attributionText: attributionText,
       );

  /// Returns a shallow copy of this [HeritageImage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HeritageImage copyWith({
    String? title,
    String? thumbnailUrl,
    String? originalUrl,
    Object? description = _Undefined,
    Object? photographer = _Undefined,
    String? licenseName,
    Object? licenseUrl = _Undefined,
    String? commonsPageUrl,
    String? attributionText,
  }) {
    return HeritageImage(
      title: title ?? this.title,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      originalUrl: originalUrl ?? this.originalUrl,
      description: description is String? ? description : this.description,
      photographer: photographer is String? ? photographer : this.photographer,
      licenseName: licenseName ?? this.licenseName,
      licenseUrl: licenseUrl is String? ? licenseUrl : this.licenseUrl,
      commonsPageUrl: commonsPageUrl ?? this.commonsPageUrl,
      attributionText: attributionText ?? this.attributionText,
    );
  }
}
