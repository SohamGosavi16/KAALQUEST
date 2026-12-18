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
import 'heritage_enrichment.dart' as _iv3sbkp0;
import 'heritage_image.dart' as _i3c2k9y8;
import 'heritage_site.dart' as _imovpp2i;
import 'historical_fact.dart' as _ijbrsaob;
import 'street_imagery_item.dart' as _ilu808q2;

/// Complete heritage detail payload combining DB, Wikipedia/Wikidata,
/// Wikimedia Commons gallery, and Mapillary street-level imagery.
abstract class HeritageDetailBundle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HeritageDetailBundle._({
    required this.site,
    this.enrichment,
    required this.verifiedFacts,
    required this.gallery,
    required this.streetImagery,
    required this.streetImageryAvailable,
    this.streetImageryNotice,
  });

  factory HeritageDetailBundle({
    required _imovpp2i.HeritageSite site,
    _iv3sbkp0.HeritageEnrichment? enrichment,
    required List<_ijbrsaob.HistoricalFact> verifiedFacts,
    required List<_i3c2k9y8.HeritageImage> gallery,
    required List<_ilu808q2.StreetImageryItem> streetImagery,
    required bool streetImageryAvailable,
    String? streetImageryNotice,
  }) = _HeritageDetailBundleImpl;

  factory HeritageDetailBundle.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return HeritageDetailBundle(
      site: _i5wq0b4s.Protocol().deserialize<_imovpp2i.HeritageSite>(
        jsonSerialization['site'],
      ),
      enrichment: jsonSerialization['enrichment'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_iv3sbkp0.HeritageEnrichment>(
              jsonSerialization['enrichment'],
            ),
      verifiedFacts: _i5wq0b4s.Protocol()
          .deserialize<List<_ijbrsaob.HistoricalFact>>(
            jsonSerialization['verifiedFacts'],
          ),
      gallery: _i5wq0b4s.Protocol().deserialize<List<_i3c2k9y8.HeritageImage>>(
        jsonSerialization['gallery'],
      ),
      streetImagery: _i5wq0b4s.Protocol()
          .deserialize<List<_ilu808q2.StreetImageryItem>>(
            jsonSerialization['streetImagery'],
          ),
      streetImageryAvailable: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['streetImageryAvailable'],
      ),
      streetImageryNotice: jsonSerialization['streetImageryNotice'] as String?,
    );
  }

  _imovpp2i.HeritageSite site;

  _iv3sbkp0.HeritageEnrichment? enrichment;

  List<_ijbrsaob.HistoricalFact> verifiedFacts;

  List<_i3c2k9y8.HeritageImage> gallery;

  List<_ilu808q2.StreetImageryItem> streetImagery;

  bool streetImageryAvailable;

  String? streetImageryNotice;

  /// Returns a shallow copy of this [HeritageDetailBundle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HeritageDetailBundle copyWith({
    _imovpp2i.HeritageSite? site,
    _iv3sbkp0.HeritageEnrichment? enrichment =
        const _UndefinedHeritageDetailBundle$enrichment(),
    List<_ijbrsaob.HistoricalFact>? verifiedFacts,
    List<_i3c2k9y8.HeritageImage>? gallery,
    List<_ilu808q2.StreetImageryItem>? streetImagery,
    bool? streetImageryAvailable,
    String? streetImageryNotice,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HeritageDetailBundle',
      'site': site.toJson(),
      if (enrichment != null) 'enrichment': enrichment?.toJson(),
      'verifiedFacts': verifiedFacts.toJson(valueToJson: (v) => v.toJson()),
      'gallery': gallery.toJson(valueToJson: (v) => v.toJson()),
      'streetImagery': streetImagery.toJson(valueToJson: (v) => v.toJson()),
      'streetImageryAvailable': streetImageryAvailable,
      if (streetImageryNotice != null)
        'streetImageryNotice': streetImageryNotice,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HeritageDetailBundle',
      'site': site.toJsonForProtocol(),
      if (enrichment != null) 'enrichment': enrichment?.toJsonForProtocol(),
      'verifiedFacts': verifiedFacts.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'gallery': gallery.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'streetImagery': streetImagery.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'streetImageryAvailable': streetImageryAvailable,
      if (streetImageryNotice != null)
        'streetImageryNotice': streetImageryNotice,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedHeritageDetailBundle$enrichment extends _isc.UndefinedSentinel
    implements _iv3sbkp0.HeritageEnrichment {
  const _UndefinedHeritageDetailBundle$enrichment();
}

class _HeritageDetailBundleImpl extends HeritageDetailBundle {
  _HeritageDetailBundleImpl({
    required _imovpp2i.HeritageSite site,
    _iv3sbkp0.HeritageEnrichment? enrichment,
    required List<_ijbrsaob.HistoricalFact> verifiedFacts,
    required List<_i3c2k9y8.HeritageImage> gallery,
    required List<_ilu808q2.StreetImageryItem> streetImagery,
    required bool streetImageryAvailable,
    String? streetImageryNotice,
  }) : super._(
         site: site,
         enrichment: enrichment,
         verifiedFacts: verifiedFacts,
         gallery: gallery,
         streetImagery: streetImagery,
         streetImageryAvailable: streetImageryAvailable,
         streetImageryNotice: streetImageryNotice,
       );

  /// Returns a shallow copy of this [HeritageDetailBundle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HeritageDetailBundle copyWith({
    _imovpp2i.HeritageSite? site,
    _iv3sbkp0.HeritageEnrichment? enrichment =
        const _UndefinedHeritageDetailBundle$enrichment(),
    List<_ijbrsaob.HistoricalFact>? verifiedFacts,
    List<_i3c2k9y8.HeritageImage>? gallery,
    List<_ilu808q2.StreetImageryItem>? streetImagery,
    bool? streetImageryAvailable,
    Object? streetImageryNotice = _Undefined,
  }) {
    return HeritageDetailBundle(
      site: site ?? this.site.copyWith(),
      enrichment: enrichment is _isc.UndefinedSentinel
          ? this.enrichment?.copyWith()
          : enrichment,
      verifiedFacts:
          verifiedFacts ??
          this.verifiedFacts.map((e0) => e0.copyWith()).toList(),
      gallery: gallery ?? this.gallery.map((e0) => e0.copyWith()).toList(),
      streetImagery:
          streetImagery ??
          this.streetImagery.map((e0) => e0.copyWith()).toList(),
      streetImageryAvailable:
          streetImageryAvailable ?? this.streetImageryAvailable,
      streetImageryNotice: streetImageryNotice is String?
          ? streetImageryNotice
          : this.streetImageryNotice,
    );
  }
}
