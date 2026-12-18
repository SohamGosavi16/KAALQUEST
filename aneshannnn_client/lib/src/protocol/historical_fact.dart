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
import 'verification_status.dart' as _i6gc4kpj;

/// Sourced, verifiable historical fact kept separate from AI narration.
abstract class HistoricalFact
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HistoricalFact._({
    this.id,
    required this.heritageSiteId,
    this.heritageSite,
    required this.title,
    required this.content,
    this.eraLabel,
    required this.sourceTitle,
    this.sourceAuthor,
    this.sourceUrl,
    this.sourceCitation,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    this.verifiedByUserProfileId,
    this.verifiedAt,
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : verificationStatus =
           verificationStatus ?? _i6gc4kpj.VerificationStatus.pending,
       isPublished = isPublished ?? false,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory HistoricalFact({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required String title,
    required String content,
    String? eraLabel,
    required String sourceTitle,
    String? sourceAuthor,
    String? sourceUrl,
    String? sourceCitation,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    int? verifiedByUserProfileId,
    DateTime? verifiedAt,
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _HistoricalFactImpl;

  factory HistoricalFact.fromJson(Map<String, dynamic> jsonSerialization) {
    return HistoricalFact(
      id: jsonSerialization['id'] as int?,
      heritageSiteId: jsonSerialization['heritageSiteId'] as int,
      heritageSite: jsonSerialization['heritageSite'] == null
          ? null
          : _i5wq0b4s.Protocol().deserialize<_imovpp2i.HeritageSite>(
              jsonSerialization['heritageSite'],
            ),
      title: jsonSerialization['title'] as String,
      content: jsonSerialization['content'] as String,
      eraLabel: jsonSerialization['eraLabel'] as String?,
      sourceTitle: jsonSerialization['sourceTitle'] as String,
      sourceAuthor: jsonSerialization['sourceAuthor'] as String?,
      sourceUrl: jsonSerialization['sourceUrl'] as String?,
      sourceCitation: jsonSerialization['sourceCitation'] as String?,
      verificationStatus: jsonSerialization['verificationStatus'] == null
          ? null
          : _i6gc4kpj.VerificationStatus.fromJson(
              (jsonSerialization['verificationStatus'] as String),
            ),
      verifiedByUserProfileId:
          jsonSerialization['verifiedByUserProfileId'] as int?,
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['verifiedAt'],
            ),
      isPublished: jsonSerialization['isPublished'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isPublished']),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int heritageSiteId;

  /// Associated heritage site.
  _imovpp2i.HeritageSite? heritageSite;

  /// Short title of the historical fact.
  String title;

  /// Verified historical fact body text.
  String content;

  /// Optional era or year label for this fact.
  String? eraLabel;

  /// Mandatory source title for attribution.
  String sourceTitle;

  /// Optional source author or institution.
  String? sourceAuthor;

  /// Optional reference URL for the source.
  String? sourceUrl;

  /// Optional formal citation text (book, page, archive ref).
  String? sourceCitation;

  /// Verification workflow status.
  _i6gc4kpj.VerificationStatus verificationStatus;

  /// Optional UserProfile ID of the reviewer who verified this fact.
  int? verifiedByUserProfileId;

  /// Timestamp when the fact was verified.
  DateTime? verifiedAt;

  /// Whether this fact is approved for player display.
  bool isPublished;

  /// Creation timestamp.
  DateTime createdAt;

  /// Last update timestamp.
  DateTime updatedAt;

  /// Returns a shallow copy of this [HistoricalFact]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HistoricalFact copyWith({
    int? id,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedHistoricalFact$heritageSite(),
    String? title,
    String? content,
    String? eraLabel,
    String? sourceTitle,
    String? sourceAuthor,
    String? sourceUrl,
    String? sourceCitation,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    int? verifiedByUserProfileId,
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HistoricalFact',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null) 'heritageSite': heritageSite?.toJson(),
      'title': title,
      'content': content,
      if (eraLabel != null) 'eraLabel': eraLabel,
      'sourceTitle': sourceTitle,
      if (sourceAuthor != null) 'sourceAuthor': sourceAuthor,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
      if (sourceCitation != null) 'sourceCitation': sourceCitation,
      'verificationStatus': verificationStatus.toJson(),
      if (verifiedByUserProfileId != null)
        'verifiedByUserProfileId': verifiedByUserProfileId,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      'isPublished': isPublished,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HistoricalFact',
      if (id != null) 'id': id,
      'heritageSiteId': heritageSiteId,
      if (heritageSite != null)
        'heritageSite': heritageSite?.toJsonForProtocol(),
      'title': title,
      'content': content,
      if (eraLabel != null) 'eraLabel': eraLabel,
      'sourceTitle': sourceTitle,
      if (sourceAuthor != null) 'sourceAuthor': sourceAuthor,
      if (sourceUrl != null) 'sourceUrl': sourceUrl,
      if (sourceCitation != null) 'sourceCitation': sourceCitation,
      'verificationStatus': verificationStatus.toJson(),
      if (verifiedByUserProfileId != null)
        'verifiedByUserProfileId': verifiedByUserProfileId,
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
      'isPublished': isPublished,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedHistoricalFact$heritageSite extends _isc.UndefinedSentinel
    implements _imovpp2i.HeritageSite {
  const _UndefinedHistoricalFact$heritageSite();
}

class _HistoricalFactImpl extends HistoricalFact {
  _HistoricalFactImpl({
    int? id,
    required int heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite,
    required String title,
    required String content,
    String? eraLabel,
    required String sourceTitle,
    String? sourceAuthor,
    String? sourceUrl,
    String? sourceCitation,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    int? verifiedByUserProfileId,
    DateTime? verifiedAt,
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         heritageSiteId: heritageSiteId,
         heritageSite: heritageSite,
         title: title,
         content: content,
         eraLabel: eraLabel,
         sourceTitle: sourceTitle,
         sourceAuthor: sourceAuthor,
         sourceUrl: sourceUrl,
         sourceCitation: sourceCitation,
         verificationStatus: verificationStatus,
         verifiedByUserProfileId: verifiedByUserProfileId,
         verifiedAt: verifiedAt,
         isPublished: isPublished,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [HistoricalFact]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HistoricalFact copyWith({
    Object? id = _Undefined,
    int? heritageSiteId,
    _imovpp2i.HeritageSite? heritageSite =
        const _UndefinedHistoricalFact$heritageSite(),
    String? title,
    String? content,
    Object? eraLabel = _Undefined,
    String? sourceTitle,
    Object? sourceAuthor = _Undefined,
    Object? sourceUrl = _Undefined,
    Object? sourceCitation = _Undefined,
    _i6gc4kpj.VerificationStatus? verificationStatus,
    Object? verifiedByUserProfileId = _Undefined,
    DateTime? verifiedAt = const _isc.$UndefinedDateTime(),
    bool? isPublished,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return HistoricalFact(
      id: id is int? ? id : this.id,
      heritageSiteId: heritageSiteId ?? this.heritageSiteId,
      heritageSite: heritageSite is _isc.UndefinedSentinel
          ? this.heritageSite?.copyWith()
          : heritageSite,
      title: title ?? this.title,
      content: content ?? this.content,
      eraLabel: eraLabel is String? ? eraLabel : this.eraLabel,
      sourceTitle: sourceTitle ?? this.sourceTitle,
      sourceAuthor: sourceAuthor is String? ? sourceAuthor : this.sourceAuthor,
      sourceUrl: sourceUrl is String? ? sourceUrl : this.sourceUrl,
      sourceCitation: sourceCitation is String?
          ? sourceCitation
          : this.sourceCitation,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      verifiedByUserProfileId: verifiedByUserProfileId is int?
          ? verifiedByUserProfileId
          : this.verifiedByUserProfileId,
      verifiedAt: verifiedAt is _isc.UndefinedSentinel
          ? this.verifiedAt
          : verifiedAt,
      isPublished: isPublished ?? this.isPublished,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
