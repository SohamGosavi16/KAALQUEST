import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'regional_heritage_data.dart';

/// Idempotent seeder for verified, sourced regional historical facts.
class HistoricalFactSeeder {
  const HistoricalFactSeeder._();

  /// Seeds 3 verified [HistoricalFact] rows per regional heritage site.
  /// Safe to run repeatedly; keyed by `(heritageSiteId, title)`.
  static Future<int> seedRegionalFacts(Session session) async {
    final sites = await HeritageSite.db.find(
      session,
      where: (t) => t.isActive.equals(true),
    );
    final siteIdBySlug = <String, int>{
      for (final s in sites)
        if (s.id != null) s.slug: s.id!,
    };

    var inserted = 0;
    final now = DateTime.now().toUtc();

    for (final spec in regionalNashikSites) {
      final siteId = siteIdBySlug[spec.slug];
      if (siteId == null) continue;

      for (final fact in spec.buildFacts()) {
        final existing = await HistoricalFact.db.findFirstRow(
          session,
          where: (t) =>
              t.heritageSiteId.equals(siteId) & t.title.equals(fact.title),
        );
        if (existing != null) continue;

        await HistoricalFact.db.insertRow(
          session,
          HistoricalFact(
            heritageSiteId: siteId,
            title: fact.title,
            content: fact.content,
            eraLabel: fact.eraLabel,
            sourceTitle: fact.sourceTitle,
            sourceUrl: fact.sourceUrl,
            verificationStatus: VerificationStatus.verified,
            verifiedAt: now,
            isPublished: true,
            createdAt: now,
            updatedAt: now,
          ),
        );
        inserted++;
      }
    }

    if (inserted > 0) {
      session.log(
        'Seeded $inserted verified regional historical fact(s).',
        level: LogLevel.info,
      );
    }
    return inserted;
  }
}
