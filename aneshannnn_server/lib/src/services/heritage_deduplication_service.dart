import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Idempotent reconciliation service that ensures each UNESCO World Heritage
/// property has one canonical active record and links regional component
/// monuments to their parent UNESCO serial properties without deleting data.
class HeritageDeduplicationService {
  const HeritageDeduplicationService._();

  static const Map<String, String> _serialComponentParents = {
    'brihadisvara-temple-thanjavur': '250', // Great Living Chola Temples
    'amer-fort-jaipur': '247', // Hill Forts of Rajasthan
    'shore-temple-mahabalipuram': '249', // Group of Monuments at Mahabalipuram
    'basilica-of-bom-jesus-goa': '234', // Churches and Convents of Goa
  };

  /// Reconciles known overlapping Indian UNESCO records and component links.
  static Future<int> reconcileDuplicates(Session session) async {
    var changes = 0;

    // 1. Merge duplicate Qutub Minar (qutub-minar vs unesco-233-...)
    final primaryQutub = await HeritageSite.db.findFirstRow(
      session,
      where: (t) => t.slug.equals('qutub-minar') & t.isActive.equals(true),
    );
    final dupQutub = await HeritageSite.db.findFirstRow(
      session,
      where: (t) =>
          t.unescoId.equals('233') &
          t.slug.notEquals('qutub-minar') &
          t.isComponent.equals(false) &
          t.isActive.equals(true),
    );

    if (primaryQutub != null &&
        dupQutub != null &&
        primaryQutub.id != dupQutub.id) {
      final primaryId = primaryQutub.id!;
      final dupId = dupQutub.id!;

      await session.db.transaction((transaction) async {
        // Deactivate duplicate first to keep unescoId/metadata clean.
        dupQutub
          ..isActive = false
          ..updatedAt = DateTime.now().toUtc();
        await HeritageSite.db.updateRow(
          session,
          dupQutub,
          transaction: transaction,
        );

        primaryQutub
          ..name = dupQutub.name
          ..unescoId = dupQutub.unescoId ?? '233'
          ..region = dupQutub.region ?? primaryQutub.region
          ..unescoCategory = dupQutub.unescoCategory ?? 'Cultural'
          ..yearInscribed = dupQutub.yearInscribed ?? 1993
          ..unescoUrl = dupQutub.unescoUrl ?? primaryQutub.unescoUrl
          ..externalImageUrl =
              dupQutub.externalImageUrl ?? primaryQutub.externalImageUrl
          ..attribution = dupQutub.attribution ?? primaryQutub.attribution
          ..updatedAt = DateTime.now().toUtc();
        await HeritageSite.db.updateRow(
          session,
          primaryQutub,
          transaction: transaction,
        );

        // Deactivate duplicate auto-generated challenges on dupId since
        // primaryId already retains its handcrafted Indian challenges.
        await session.db.unsafeExecute(
          'UPDATE challenges SET "isActive" = false WHERE "heritageSiteId" = $dupId',
          transaction: transaction,
        );
        await session.db.unsafeExecute(
          'UPDATE mystery_locations SET "isActive" = false WHERE "heritageSiteId" = $dupId',
          transaction: transaction,
        );
        await session.db.unsafeExecute(
          'UPDATE expeditions SET "heritageSiteId" = $primaryId WHERE "heritageSiteId" = $dupId',
          transaction: transaction,
        );
        await session.db.unsafeExecute(
          'UPDATE expedition_destinations SET "heritageSiteId" = $primaryId WHERE "heritageSiteId" = $dupId',
          transaction: transaction,
        );
      });
      changes++;
    }

    // 2. Link Indian serial component monuments to their parent UNESCO property.
    for (final entry in _serialComponentParents.entries) {
      final comp = await HeritageSite.db.findFirstRow(
        session,
        where: (t) => t.slug.equals(entry.key) & t.isActive.equals(true),
      );
      if (comp == null) continue;
      final parent = await HeritageSite.db.findFirstRow(
        session,
        where: (t) =>
            t.unescoId.equals(entry.value) &
            t.isComponent.equals(false) &
            t.isActive.equals(true),
      );
      if (parent == null) continue;
      if (!comp.isComponent || comp.parentUnescoId != entry.value) {
        comp
          ..isComponent = true
          ..parentUnescoId = entry.value
          ..unescoCategory = comp.unescoCategory ?? parent.unescoCategory
          ..region = comp.region ?? parent.region
          ..updatedAt = DateTime.now().toUtc();
        await HeritageSite.db.updateRow(session, comp);
        changes++;
      }
    }

    if (changes > 0) {
      session.log(
        'HeritageDeduplicationService: reconciled $changes heritage record(s).',
        level: LogLevel.info,
      );
    }
    return changes;
  }
}
