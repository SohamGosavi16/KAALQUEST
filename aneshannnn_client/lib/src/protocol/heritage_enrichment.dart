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

/// Cached Wikipedia and Wikidata historical metadata for a HeritageSite.
abstract class HeritageEnrichment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HeritageEnrichment._({
    this.id,
    required this.heritageSiteId,
    this.heritageSite,
    this.wikipediaTitle,
    this.wikipediaUrl,
    this.summary,
    this.wikidataId,
    this.constructionPeriod,
    this.historicalEra,
    this.architectOrBuilder,
    this.unescoDesignation,
    DateTime? fetchedAt,
  }) : fetchedAt = fetchedAt ?? DateTime.now();

  factory HeritageEnrichment({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    String? wikipediaTitle,
    String? wikipediaUrl,
    String? summary,
    String? wikidataId,
    String? constructionPeriod,
    String? historicalEra,
    String? architectOrBuilder,
    String? unescoDesignation,
    DateTime? fetchedAt,
  }) = _HeritageEnrichmentImpl;

  factory HeritageEnrichment.fromJson(Map<String, dynamic> jsonSerialization) {
    return HeritageEnrichment(
      id: jsonSerialization['id'] as int?,
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      heritageSite: jsonSerialization['heritageSite'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_imovpp2i.HeritageSite>(
              jsonSerialization['heritageSite'],
            ),
      wikipediaTitle: jsonSerialization['wikipediaTitle'] as String?,
      wikipediaUrl: jsonSerialization['wikipediaUrl'] as String?,
      summary: jsonSerialization['summary'] as String?,
      wikidataId: jsonSerialization['wikidataId'] as String?,
      constructionPeriod: jsonSerialization['constructionPeriod'] as String?,
      historicalEra: jsonSerialization['historicalEra'] as String?,
      architectOrBuilder: jsonSerialization['architectOrBuilder'] as String?,
      unescoDesignation: jsonSerialization['unescoDesignation'] as String?,
      fetchedAt: jsonSerialization['fetchedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['fetchedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int heritageSiteId;

  _imovpp2i.HeritageSite? heritageSite;

  String? wikipediaTitle;

  String? wikipediaUrl;

  String? summary;

  String? wikidataId;

  String? constructionPeriod;

  String? historicalEra;

  String? architectOrBuilder;

  String? unescoDesignation;

  DateTime fetchedAt;

  /// Returns a shallow copy of this [HeritageEnrichment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HeritageEnrichment copyWith({
    int? id,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedHeritageEnrichment$heritageSite(),
    String? wikipediaTitle,
    String? wikipediaUrl,
    String? summary,
    String? wikidataId,
    String? constructionPeriod,
    String? historicalEra,
    String? architectOrBuilder,
    String? unescoDesignation,
    DateTime? fetchedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritageEnrichment',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null) 'heritageSite': heritageSite?.toJson(),
      if (wikipediaTitle != null) 'wikipediaTitle': wikipediaTitle,
      if (wikipediaUrl != null) 'wikipediaUrl': wikipediaUrl,
      if (summary != null) 'summary': summary,
      if (wikidataId != null) 'wikidataId': wikidataId,
      if (constructionPeriod != null) 'constructionPeriod': constructionPeriod,
      if (historicalEra != null) 'historicalEra': historicalEra,
      if (architectOrBuilder != null) 'architectOrBuilder': architectOrBuilder,
      if (unescoDesignation != null) 'unescoDesignation': unescoDesignation,
      'fetchedAt': fetchedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritageEnrichment',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null)
        'heritageSite': heritageSite?.toJsonForProtocol(),
      if (wikipediaTitle != null) 'wikipediaTitle': wikipediaTitle,
      if (wikipediaUrl != null) 'wikipediaUrl': wikipediaUrl,
      if (summary != null) 'summary': summary,
      if (wikidataId != null) 'wikidataId': wikidataId,
      if (constructionPeriod != null) 'constructionPeriod': constructionPeriod,
      if (historicalEra != null) 'historicalEra': historicalEra,
      if (architectOrBuilder != null) 'architectOrBuilder': architectOrBuilder,
      if (unescoDesignation != null) 'unescoDesignation': unescoDesignation,
      'fetchedAt': fetchedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedHeritageEnrichment$heritageSite extends _isc.UndefinedSentinel
    implements _imovpp2i.HeritageSite {
  const _UndefinedHeritageEnrichment$heritageSite();
}

class _HeritageEnrichmentImpl extends HeritageEnrichment {
  _HeritageEnrichmentImpl({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    String? wikipediaTitle,
    String? wikipediaUrl,
    String? summary,
    String? wikidataId,
    String? constructionPeriod,
    String? historicalEra,
    String? architectOrBuilder,
    String? unescoDesignation,
    DateTime? fetchedAt,
  }) : super._(
         id: id,
         heritageSiteId: heritageSiteId,
         heritageSite: heritageSite,
         wikipediaTitle: wikipediaTitle,
         wikipediaUrl: wikipediaUrl,
         summary: summary,
         wikidataId: wikidataId,
         constructionPeriod: constructionPeriod,
         historicalEra: historicalEra,
         architectOrBuilder: architectOrBuilder,
         unescoDesignation: unescoDesignation,
         fetchedAt: fetchedAt,
       );

  /// Returns a shallow copy of this [HeritageEnrichment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HeritageEnrichment copyWith({
    Object? id = _Undefined,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedHeritageEnrichment$heritageSite(),
    Object? wikipediaTitle = _Undefined,
    Object? wikipediaUrl = _Undefined,
    Object? summary = _Undefined,
    Object? wikidataId = _Undefined,
    Object? constructionPeriod = _Undefined,
    Object? historicalEra = _Undefined,
    Object? architectOrBuilder = _Undefined,
    Object? unescoDesignation = _Undefined,
    DateTime? fetchedAt,
  }) {
    return HeritageEnrichment(
      id: id is int? ? id : this.id,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      heritageSite: heritageSite is _isc.UndefinedSentinel
          ? this.heritageSite?.copyWith()
          : heritageSite,
      wikipediaTitle: wikipediaTitle is String?
          ? wikipediaTitle
          : this.wikipediaTitle,
      wikipediaUrl: wikipediaUrl is String? ? wikipediaUrl : this.wikipediaUrl,
      summary: summary is String? ? summary : this.summary,
      wikidataId: wikidataId is String? ? wikidataId : this.wikidataId,
      constructionPeriod: constructionPeriod is String?
          ? constructionPeriod
          : this.constructionPeriod,
      historicalEra: historicalEra is String?
          ? historicalEra
          : this.historicalEra,
      architectOrBuilder: architectOrBuilder is String?
          ? architectOrBuilder
          : this.architectOrBuilder,
      unescoDesignation: unescoDesignation is String?
          ? unescoDesignation
          : this.unescoDesignation,
      fetchedAt: fetchedAt ?? this.fetchedAt,
    );
  }
}
