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

/// Content coverage and quality report across all heritage sites and challenges.
abstract class ContentCoverageReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ContentCoverageReport._({
    required this.totalSites,
    required this.totalMainSites,
    required this.sitesWithAtLeastThreeQuizChallenges,
    required this.sitesWithExpeditionContent,
    required this.sitesWithExpeditionOnlyChallenges,
    required this.sitesMissingImages,
    required this.sitesAwaitingContentGeneration,
    required this.totalChallenges,
    required this.duplicateQuestionsCount,
    required this.invalidQuestionsCount,
    required this.generatedAt,
  });

  factory ContentCoverageReport({
    required int totalSites,
    required int totalMainSites,
    required int sitesWithAtLeastThreeQuizChallenges,
    required int sitesWithExpeditionContent,
    required int sitesWithExpeditionOnlyChallenges,
    required int sitesMissingImages,
    required int sitesAwaitingContentGeneration,
    required int totalChallenges,
    required int duplicateQuestionsCount,
    required int invalidQuestionsCount,
    required DateTime generatedAt,
  }) = _ContentCoverageReportImpl;

  factory ContentCoverageReport.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ContentCoverageReport(
      totalSites: jsonSerialization['totalSites'] as int,
      totalMainSites: jsonSerialization['totalMainSites'] as int,
      sitesWithAtLeastThreeQuizChallenges:
          jsonSerialization['sitesWithAtLeastThreeQuizChallenges'] as int,
      sitesWithExpeditionContent:
          jsonSerialization['sitesWithExpeditionContent'] as int,
      sitesWithExpeditionOnlyChallenges:
          jsonSerialization['sitesWithExpeditionOnlyChallenges'] as int,
      sitesMissingImages: jsonSerialization['sitesMissingImages'] as int,
      sitesAwaitingContentGeneration:
          jsonSerialization['sitesAwaitingContentGeneration'] as int,
      totalChallenges: jsonSerialization['totalChallenges'] as int,
      duplicateQuestionsCount:
          jsonSerialization['duplicateQuestionsCount'] as int,
      invalidQuestionsCount: jsonSerialization['invalidQuestionsCount'] as int,
      generatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['generatedAt'],
      ),
    );
  }

  int totalSites;

  int totalMainSites;

  int sitesWithAtLeastThreeQuizChallenges;

  int sitesWithExpeditionContent;

  int sitesWithExpeditionOnlyChallenges;

  int sitesMissingImages;

  int sitesAwaitingContentGeneration;

  int totalChallenges;

  int duplicateQuestionsCount;

  int invalidQuestionsCount;

  DateTime generatedAt;

  /// Returns a shallow copy of this [ContentCoverageReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ContentCoverageReport copyWith({
    int? totalSites,
    int? totalMainSites,
    int? sitesWithAtLeastThreeQuizChallenges,
    int? sitesWithExpeditionContent,
    int? sitesWithExpeditionOnlyChallenges,
    int? sitesMissingImages,
    int? sitesAwaitingContentGeneration,
    int? totalChallenges,
    int? duplicateQuestionsCount,
    int? invalidQuestionsCount,
    DateTime? generatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ContentCoverageReport',
      'totalSites': totalSites,
      'totalMainSites': totalMainSites,
      'sitesWithAtLeastThreeQuizChallenges':
          sitesWithAtLeastThreeQuizChallenges,
      'sitesWithExpeditionContent': sitesWithExpeditionContent,
      'sitesWithExpeditionOnlyChallenges': sitesWithExpeditionOnlyChallenges,
      'sitesMissingImages': sitesMissingImages,
      'sitesAwaitingContentGeneration': sitesAwaitingContentGeneration,
      'totalChallenges': totalChallenges,
      'duplicateQuestionsCount': duplicateQuestionsCount,
      'invalidQuestionsCount': invalidQuestionsCount,
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ContentCoverageReport',
      'totalSites': totalSites,
      'totalMainSites': totalMainSites,
      'sitesWithAtLeastThreeQuizChallenges':
          sitesWithAtLeastThreeQuizChallenges,
      'sitesWithExpeditionContent': sitesWithExpeditionContent,
      'sitesWithExpeditionOnlyChallenges': sitesWithExpeditionOnlyChallenges,
      'sitesMissingImages': sitesMissingImages,
      'sitesAwaitingContentGeneration': sitesAwaitingContentGeneration,
      'totalChallenges': totalChallenges,
      'duplicateQuestionsCount': duplicateQuestionsCount,
      'invalidQuestionsCount': invalidQuestionsCount,
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ContentCoverageReportImpl extends ContentCoverageReport {
  _ContentCoverageReportImpl({
    required int totalSites,
    required int totalMainSites,
    required int sitesWithAtLeastThreeQuizChallenges,
    required int sitesWithExpeditionContent,
    required int sitesWithExpeditionOnlyChallenges,
    required int sitesMissingImages,
    required int sitesAwaitingContentGeneration,
    required int totalChallenges,
    required int duplicateQuestionsCount,
    required int invalidQuestionsCount,
    required DateTime generatedAt,
  }) : super._(
         totalSites: totalSites,
         totalMainSites: totalMainSites,
         sitesWithAtLeastThreeQuizChallenges:
             sitesWithAtLeastThreeQuizChallenges,
         sitesWithExpeditionContent: sitesWithExpeditionContent,
         sitesWithExpeditionOnlyChallenges: sitesWithExpeditionOnlyChallenges,
         sitesMissingImages: sitesMissingImages,
         sitesAwaitingContentGeneration: sitesAwaitingContentGeneration,
         totalChallenges: totalChallenges,
         duplicateQuestionsCount: duplicateQuestionsCount,
         invalidQuestionsCount: invalidQuestionsCount,
         generatedAt: generatedAt,
       );

  /// Returns a shallow copy of this [ContentCoverageReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ContentCoverageReport copyWith({
    int? totalSites,
    int? totalMainSites,
    int? sitesWithAtLeastThreeQuizChallenges,
    int? sitesWithExpeditionContent,
    int? sitesWithExpeditionOnlyChallenges,
    int? sitesMissingImages,
    int? sitesAwaitingContentGeneration,
    int? totalChallenges,
    int? duplicateQuestionsCount,
    int? invalidQuestionsCount,
    DateTime? generatedAt,
  }) {
    return ContentCoverageReport(
      totalSites: totalSites ?? this.totalSites,
      totalMainSites: totalMainSites ?? this.totalMainSites,
      sitesWithAtLeastThreeQuizChallenges:
          sitesWithAtLeastThreeQuizChallenges ??
          this.sitesWithAtLeastThreeQuizChallenges,
      sitesWithExpeditionContent:
          sitesWithExpeditionContent ?? this.sitesWithExpeditionContent,
      sitesWithExpeditionOnlyChallenges:
          sitesWithExpeditionOnlyChallenges ??
          this.sitesWithExpeditionOnlyChallenges,
      sitesMissingImages: sitesMissingImages ?? this.sitesMissingImages,
      sitesAwaitingContentGeneration:
          sitesAwaitingContentGeneration ?? this.sitesAwaitingContentGeneration,
      totalChallenges: totalChallenges ?? this.totalChallenges,
      duplicateQuestionsCount:
          duplicateQuestionsCount ?? this.duplicateQuestionsCount,
      invalidQuestionsCount:
          invalidQuestionsCount ?? this.invalidQuestionsCount,
      generatedAt: generatedAt ?? this.generatedAt,
    );
  }
}
