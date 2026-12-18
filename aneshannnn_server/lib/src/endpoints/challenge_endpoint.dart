import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/progression_service.dart';
import '../services/unesco_quiz_seeder.dart';
import '../utils/auth_utils.dart';
import '../utils/expedition_events.dart';
import '../utils/geo_utils.dart';
import '../utils/xp_utils.dart';

/// Handles challenge retrieval, server-side verification, and XP awards.
class ChallengeEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Lists active challenges for a heritage site (without expected answers).
  Future<List<Challenge>> getChallengesForSite(
    Session session,
    int siteId, {
    int? difficulty,
    bool? completedOnly,
    bool? includeExpeditionOnly,
  }) async {
    if (siteId <= 0) {
      throw ArgumentError('siteId must be a positive integer.');
    }
    var targetSiteId = siteId;
    var challenges = await Challenge.db.find(
      session,
      where: (t) =>
          t.heritageSiteId.equals(targetSiteId) & t.isActive.equals(true),
      orderBy: (t) => t.orderIndex,
    );

    // If a UNESCO component has no direct challenges, fall back to its parent site.
    if (challenges.isEmpty) {
      final site = await HeritageSite.db.findById(session, siteId);
      if (site != null && site.isComponent && site.parentUnescoId != null) {
        final parent = await HeritageSite.db.findFirstRow(
          session,
          where: (t) =>
              t.unescoId.equals(site.parentUnescoId) &
              t.isComponent.equals(false) &
              t.isActive.equals(true),
        );
        if (parent?.id != null) {
          challenges = await Challenge.db.find(
            session,
            where: (t) =>
                t.heritageSiteId.equals(parent!.id!) & t.isActive.equals(true),
            orderBy: (t) => t.orderIndex,
          );
        }
      }
    }

    var filtered = challenges.where((c) {
      if (!(includeExpeditionOnly ?? false) && c.mode == 'expedition_only') {
        return false;
      }
      if (difficulty != null && c.difficulty != difficulty) {
        return false;
      }
      return true;
    }).toList();

    if (completedOnly != null) {
      final profile = await requireUserProfile(session);
      final submissions = await ChallengeSubmission.db.find(
        session,
        where: (t) =>
            t.userProfileId.equals(profile.id!) &
            t.verificationStatus.equals(SubmissionStatus.approved),
      );
      final completedIds = submissions.map((s) => s.challengeId).toSet();
      filtered = filtered.where((c) {
        final isDone = c.id != null && completedIds.contains(c.id);
        return completedOnly ? isDone : !isDone;
      }).toList();
    }

    return filtered.map(_sanitizeChallenge).toList();
  }

  /// Paginated global heritage site query for Individual Challenges filtering.
  Future<GlobalHeritageResult> getSitesForChallenges(
    Session session, {
    String? country,
    String? category,
    String? searchQuery,
    int limit = 50,
    int offset = 0,
  }) async {
    final safeLimit = limit.clamp(1, 100);
    final safeOffset = offset < 0 ? 0 : offset;
    final cleanCountry = country?.trim();
    final cleanCategory = category?.trim();
    final cleanQuery = searchQuery?.trim();

    Expression whereExpr(HeritageSiteTable t) {
      Expression expr =
          t.isActive.equals(true) &
          (t.isComponent.equals(false) |
              t.slug.inSet(const {
                'brihadisvara-temple-thanjavur',
                'amer-fort-jaipur',
                'shore-temple-mahabalipuram',
                'basilica-of-bom-jesus-goa',
              }));
      if (cleanCountry != null &&
          cleanCountry.isNotEmpty &&
          cleanCountry != 'All') {
        expr = expr & t.country.ilike('%$cleanCountry%');
      }
      if (cleanCategory != null &&
          cleanCategory.isNotEmpty &&
          cleanCategory != 'All') {
        expr = expr & t.unescoCategory.equals(cleanCategory);
      }
      if (cleanQuery != null && cleanQuery.isNotEmpty) {
        final pat = '%$cleanQuery%';
        expr =
            expr &
            (t.name.ilike(pat) | t.city.ilike(pat) | t.country.ilike(pat));
      }
      return expr;
    }

    final totalCount = await HeritageSite.db.count(session, where: whereExpr);
    final sites = await HeritageSite.db.find(
      session,
      where: whereExpr,
      orderBy: (t) => t.name,
      limit: safeLimit,
      offset: safeOffset,
    );

    return GlobalHeritageResult(
      sites: sites,
      clusters: const [],
      totalCount: totalCount,
    );
  }

  /// Returns live content coverage and quality metrics across all sites.
  Future<ContentCoverageReport> getContentCoverageReport(
    Session session,
  ) {
    return UnescoQuizSeeder.getContentCoverageReport(session);
  }

  /// Returns a single active challenge without exposing its expected answer.
  Future<Challenge?> getChallengeDetails(
    Session session,
    int challengeId,
  ) async {
    if (challengeId <= 0) {
      throw ArgumentError('challengeId must be a positive integer.');
    }
    final challenge = await Challenge.db.findFirstRow(
      session,
      where: (t) => t.id.equals(challengeId) & t.isActive.equals(true),
    );
    if (challenge == null) return null;
    return _sanitizeChallenge(challenge);
  }

  /// Returns distinct challenge IDs already approved for the current player.
  Future<List<int>> getCompletedChallengeIds(
    Session session, {
    int? siteId,
  }) async {
    final profile = await requireUserProfile(session);
    final submissions = await ChallengeSubmission.db.find(
      session,
      where: (t) =>
          t.userProfileId.equals(profile.id!) &
          t.verificationStatus.equals(SubmissionStatus.approved),
    );
    if (submissions.isEmpty) return const [];

    final approvedIds = submissions.map((s) => s.challengeId).toSet();
    if (siteId == null) {
      return approvedIds.toList();
    }

    final siteChallenges = await Challenge.db.find(
      session,
      where: (t) => t.heritageSiteId.equals(siteId) & t.isActive.equals(true),
    );
    final siteIds = siteChallenges.map((c) => c.id).whereType<int>().toSet();
    return approvedIds.where(siteIds.contains).toList();
  }

  /// Submits and validates a quiz or riddle answer on the server.
  Future<ChallengeSubmission> submitAnswer(
    Session session, {
    required int challengeId,
    required String answerText,
    int? expeditionId,
  }) async {
    final profile = await requireUserProfile(session);
    final trimmedAnswer = answerText.trim();
    if (trimmedAnswer.isEmpty || trimmedAnswer.length > 500) {
      throw ArgumentError('Answer text must be between 1 and 500 characters.');
    }

    final challenge = await _requireActiveChallenge(session, challengeId);
    if (challenge.type != ChallengeType.quiz &&
        challenge.type != ChallengeType.riddle) {
      throw StateError('This challenge does not accept text answers.');
    }
    await _validateExpeditionMembership(session, expeditionId, profile.id!);

    final expected = challenge.expectedAnswer?.trim().toLowerCase();
    final isCorrect =
        expected != null &&
        expected.isNotEmpty &&
        trimmedAnswer.toLowerCase() == expected;

    return _recordSubmissionAndAwardXp(
      session,
      challenge: challenge,
      profile: profile,
      expeditionId: expeditionId,
      answerText: trimmedAnswer,
      status: isCorrect ? SubmissionStatus.approved : SubmissionStatus.rejected,
      verificationNotes: isCorrect
          ? 'Answer verified on server.'
          : 'Submitted answer does not match.',
    );
  }

  /// Submits a photo evidence object-storage reference (never raw bytes).
  Future<ChallengeSubmission> submitPhoto(
    Session session, {
    required int challengeId,
    required String photoStoragePath,
    double? latitude,
    double? longitude,
    int? expeditionId,
  }) async {
    final profile = await requireUserProfile(session);
    final trimmedPath = photoStoragePath.trim();
    if (trimmedPath.isEmpty || trimmedPath.length > 512) {
      throw ArgumentError('Valid photoStoragePath is required.');
    }
    if (trimmedPath.contains('..') || trimmedPath.startsWith('data:')) {
      throw ArgumentError('Invalid photo storage reference.');
    }
    if ((latitude != null && longitude == null) ||
        (latitude == null && longitude != null)) {
      throw ArgumentError(
        'Both latitude and longitude must be provided together.',
      );
    }
    if (latitude != null && longitude != null) {
      validateCoordinates(latitude, longitude);
    }

    final challenge = await _requireActiveChallenge(session, challengeId);
    if (challenge.type != ChallengeType.photo) {
      throw StateError('This challenge is not a photo challenge.');
    }
    await _validateExpeditionMembership(session, expeditionId, profile.id!);

    // Photo missions remain pending until automated or moderator verification.
    return _recordSubmissionAndAwardXp(
      session,
      challenge: challenge,
      profile: profile,
      expeditionId: expeditionId,
      photoStoragePath: trimmedPath,
      submittedLatitude: latitude,
      submittedLongitude: longitude,
      status: SubmissionStatus.pending,
      verificationNotes: 'Photo submitted and awaiting verification.',
    );
  }

  /// Submits a GPS check-in and validates it against the challenge geofence.
  Future<ChallengeSubmission> submitGps(
    Session session, {
    required int challengeId,
    required double latitude,
    required double longitude,
    int? expeditionId,
  }) async {
    final profile = await requireUserProfile(session);
    validateCoordinates(latitude, longitude);

    final challenge = await _requireActiveChallenge(session, challengeId);
    if (challenge.type != ChallengeType.gps) {
      throw StateError('This challenge is not a GPS challenge.');
    }
    await _validateExpeditionMembership(session, expeditionId, profile.id!);

    final site = await HeritageSite.db.findById(
      session,
      challenge.heritageSiteId,
    );
    final targetLat = challenge.targetLatitude ?? site?.latitude;
    final targetLon = challenge.targetLongitude ?? site?.longitude;
    final targetRadius =
        challenge.targetRadiusMeters ?? site?.geofenceRadiusMeters ?? 150.0;

    if (targetLat == null || targetLon == null) {
      throw StateError('Challenge GPS target is not configured.');
    }

    final distance = haversineDistanceMeters(
      latitude,
      longitude,
      targetLat,
      targetLon,
    );
    final withinRadius = distance <= targetRadius;

    return _recordSubmissionAndAwardXp(
      session,
      challenge: challenge,
      profile: profile,
      expeditionId: expeditionId,
      submittedLatitude: latitude,
      submittedLongitude: longitude,
      status: withinRadius
          ? SubmissionStatus.approved
          : SubmissionStatus.rejected,
      verificationNotes: withinRadius
          ? 'Location verified within ${targetRadius.toStringAsFixed(1)}m (${distance.toStringAsFixed(1)}m away).'
          : 'Outside target radius of ${targetRadius.toStringAsFixed(1)}m (${distance.toStringAsFixed(1)}m away).',
    );
  }

  Challenge _sanitizeChallenge(Challenge challenge) {
    return challenge.copyWith(expectedAnswer: null, explanation: null);
  }

  Future<Challenge> _requireActiveChallenge(
    Session session,
    int challengeId,
  ) async {
    if (challengeId <= 0) {
      throw ArgumentError('challengeId must be a positive integer.');
    }
    final challenge = await Challenge.db.findFirstRow(
      session,
      where: (t) => t.id.equals(challengeId) & t.isActive.equals(true),
    );
    if (challenge == null) {
      throw StateError('Challenge not found or inactive.');
    }
    return challenge;
  }

  Future<void> _validateExpeditionMembership(
    Session session,
    int? expeditionId,
    int userProfileId,
  ) async {
    if (expeditionId == null) return;
    final member = await ExpeditionMember.db.findFirstRow(
      session,
      where: (t) =>
          t.expeditionId.equals(expeditionId) &
          t.userProfileId.equals(userProfileId) &
          t.isActive.equals(true),
    );
    if (member == null) {
      throw StateError('You are not an active member of this expedition.');
    }
  }

  Future<ChallengeSubmission> _recordSubmissionAndAwardXp(
    Session session, {
    required Challenge challenge,
    required UserProfile profile,
    required int? expeditionId,
    String? answerText,
    String? photoStoragePath,
    double? submittedLatitude,
    double? submittedLongitude,
    required SubmissionStatus status,
    required String verificationNotes,
  }) async {
    final now = DateTime.now().toUtc();
    var awardedXp = 0;

    final submission = await session.db.transaction((transaction) async {
      // Lock player progress row first so concurrent submissions for the same
      // challenge serialize cleanly and cannot double-award XP.
      final progress = await PlayerProgress.db.findFirstRow(
        session,
        where: (t) => t.userProfileId.equals(profile.id!),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );

      final alreadyApproved = await ChallengeSubmission.db.findFirstRow(
        session,
        where: (t) =>
            t.challengeId.equals(challenge.id!) &
            t.userProfileId.equals(profile.id!) &
            t.verificationStatus.equals(SubmissionStatus.approved),
        transaction: transaction,
      );

      final isFirstApproval =
          status == SubmissionStatus.approved && alreadyApproved == null;
      if (isFirstApproval) {
        awardedXp = challenge.xpReward;
      }

      final inserted = await ChallengeSubmission.db.insertRow(
        session,
        ChallengeSubmission(
          challengeId: challenge.id!,
          userProfileId: profile.id!,
          expeditionId: expeditionId,
          answerText: answerText,
          photoStoragePath: photoStoragePath,
          submittedLatitude: submittedLatitude,
          submittedLongitude: submittedLongitude,
          verificationStatus: status,
          verificationNotes:
              alreadyApproved != null && status == SubmissionStatus.approved
              ? 'Already completed previously; no duplicate XP awarded.'
              : verificationNotes,
          explanation: status == SubmissionStatus.pending
              ? null
              : challenge.explanation,
          sourceAttribution: challenge.sourceAttribution,
          correctAnswer: status == SubmissionStatus.pending
              ? null
              : challenge.expectedAnswer,
          xpAwarded: awardedXp,
          submittedAt: now,
          verifiedAt: status == SubmissionStatus.pending ? null : now,
        ),
        transaction: transaction,
      );

      if (awardedXp > 0) {
        if (progress != null) {
          final newTotalXp = progress.totalXp + awardedXp;
          final newLevel = computeLevelFromXp(newTotalXp);
          progress
            ..totalXp = newTotalXp
            ..level = newLevel
            ..rankTitle = computeRankTitle(newLevel)
            ..challengesCompletedCount = progress.challengesCompletedCount + 1
            ..lastActivityAt = now
            ..updatedAt = now;
          await ProgressionService.evaluateAndUpdate(
            session,
            progress,
            transaction: transaction,
            now: now,
          );
          await PlayerProgress.db.updateRow(
            session,
            progress,
            transaction: transaction,
          );
        }

        if (expeditionId != null) {
          final member = await ExpeditionMember.db.findFirstRow(
            session,
            where: (t) =>
                t.expeditionId.equals(expeditionId) &
                t.userProfileId.equals(profile.id!),
            transaction: transaction,
          );
          if (member != null) {
            member.score += awardedXp;
            await ExpeditionMember.db.updateRow(
              session,
              member,
              transaction: transaction,
            );
          }
        }
      }

      return inserted;
    });

    if (awardedXp > 0 && expeditionId != null) {
      final leaderboard = await loadExpeditionMembers(
        session,
        expeditionId,
        activeOnly: true,
      );
      await publishExpeditionEvent(
        session,
        ExpeditionEvent(
          type: ExpeditionEventType.challengeCompleted,
          expeditionId: expeditionId,
          userProfileId: profile.id!,
          username: profile.username,
          challengeId: challenge.id!,
          xpAwarded: awardedXp,
          leaderboard: leaderboard,
          timestamp: now,
        ),
      );
      await publishExpeditionEvent(
        session,
        ExpeditionEvent(
          type: ExpeditionEventType.leaderboardUpdated,
          expeditionId: expeditionId,
          leaderboard: leaderboard,
          timestamp: now,
        ),
      );
    }

    return submission;
  }
}
