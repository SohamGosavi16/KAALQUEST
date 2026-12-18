import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../utils/auth_utils.dart';

/// Manages authenticated player profiles, progression, and stats.
class PlayerEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Creates or returns the caller's player profile and initializes progress.
  Future<UserProfile> initializeProfile(
    Session session, {
    required String username,
    required String displayName,
    String? bio,
    String? avatarStoragePath,
    String preferredLanguage = 'en',
  }) async {
    final authUserId = requireAuthUserId(session);
    final trimmedUsername = username.trim().toLowerCase();
    final trimmedDisplayName = displayName.trim();
    final trimmedLang = preferredLanguage.trim().toLowerCase();

    if (trimmedUsername.length < 3 || trimmedUsername.length > 32) {
      throw ArgumentError('Username must be between 3 and 32 characters.');
    }
    if (!RegExp(r'^[a-z0-9_]+$').hasMatch(trimmedUsername)) {
      throw ArgumentError(
        'Username may only contain lowercase letters, numbers, and underscores.',
      );
    }
    if (trimmedDisplayName.isEmpty || trimmedDisplayName.length > 64) {
      throw ArgumentError('Display name must be between 1 and 64 characters.');
    }
    final trimmedAvatar = avatarStoragePath?.trim();
    if (trimmedAvatar != null &&
        trimmedAvatar.isNotEmpty &&
        (trimmedAvatar.length > 512 ||
            trimmedAvatar.contains('..') ||
            trimmedAvatar.startsWith('data:'))) {
      throw ArgumentError('Invalid avatar storage reference.');
    }

    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null) {
      await _ensurePlayerProgress(session, existing.id!);
      return existing;
    }

    final usernameTaken = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.username.equals(trimmedUsername),
    );
    if (usernameTaken != null) {
      throw StateError('Username "$trimmedUsername" is already taken.');
    }

    final now = DateTime.now().toUtc();
    final profile = await session.db.transaction((transaction) async {
      final created = await UserProfile.db.insertRow(
        session,
        UserProfile(
          authUserId: authUserId,
          username: trimmedUsername,
          displayName: trimmedDisplayName,
          bio: bio?.trim(),
          avatarStoragePath: avatarStoragePath?.trim(),
          preferredLanguage: trimmedLang.isEmpty ? 'en' : trimmedLang,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await PlayerProgress.db.insertRow(
        session,
        PlayerProgress(
          userProfileId: created.id!,
          totalXp: 0,
          level: 1,
          rankTitle: 'Novice Explorer',
          sitesDiscoveredCount: 0,
          challengesCompletedCount: 0,
          expeditionsCompletedCount: 0,
          achievementsJson: '[]',
          siteTitlesJson: '{}',
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );
      return created;
    });

    return profile;
  }

  /// Returns the authenticated caller's player profile.
  Future<UserProfile?> getMyProfile(Session session) async {
    final authUserId = requireAuthUserId(session);
    return UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
  }

  /// Idempotently creates or returns the authenticated caller's profile and
  /// initial progress. Safe to call after every login/session restore.
  Future<UserProfile> ensureMyProfile(Session session) async {
    final authUserId = requireAuthUserId(session);
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null) {
      await _ensurePlayerProgress(session, existing.id!);
      return existing;
    }

    final shortId = authUserId.toString().replaceAll('-', '').substring(0, 12);
    final username = 'explorer_$shortId';
    final displayName = 'Explorer ${shortId.substring(0, 6)}';

    final now = DateTime.now().toUtc();
    try {
      return await session.db.transaction((transaction) async {
        final created = await UserProfile.db.insertRow(
          session,
          UserProfile(
            authUserId: authUserId,
            username: username,
            displayName: displayName,
            preferredLanguage: 'en',
            createdAt: now,
            updatedAt: now,
          ),
          transaction: transaction,
        );
        await PlayerProgress.db.insertRow(
          session,
          PlayerProgress(
            userProfileId: created.id!,
            totalXp: 0,
            level: 1,
            rankTitle: 'Novice Explorer',
            sitesDiscoveredCount: 0,
            challengesCompletedCount: 0,
            expeditionsCompletedCount: 0,
            achievementsJson: '[]',
            siteTitlesJson: '{}',
            createdAt: now,
            updatedAt: now,
          ),
          transaction: transaction,
        );
        return created;
      });
    } catch (_) {
      final concurrent = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
      if (concurrent != null) {
        await _ensurePlayerProgress(session, concurrent.id!);
        return concurrent;
      }
      rethrow;
    }
  }

  /// Updates mutable fields on the authenticated caller's profile.
  Future<UserProfile> updateProfile(
    Session session, {
    String? displayName,
    String? bio,
    String? avatarStoragePath,
    String? preferredLanguage,
  }) async {
    final profile = await requireUserProfile(session);

    if (displayName != null) {
      final trimmed = displayName.trim();
      if (trimmed.isEmpty || trimmed.length > 64) {
        throw ArgumentError(
          'Display name must be between 1 and 64 characters.',
        );
      }
      profile.displayName = trimmed;
    }
    if (bio != null) {
      final trimmed = bio.trim();
      if (trimmed.length > 500) {
        throw ArgumentError('Bio cannot exceed 500 characters.');
      }
      profile.bio = trimmed.isEmpty ? null : trimmed;
    }
    if (avatarStoragePath != null) {
      final trimmed = avatarStoragePath.trim();
      if (trimmed.isNotEmpty &&
          (trimmed.length > 512 ||
              trimmed.contains('..') ||
              trimmed.startsWith('data:'))) {
        throw ArgumentError('Invalid avatar storage reference.');
      }
      profile.avatarStoragePath = trimmed.isEmpty ? null : trimmed;
    }
    if (preferredLanguage != null) {
      final trimmed = preferredLanguage.trim().toLowerCase();
      if (trimmed.isEmpty || trimmed.length > 10) {
        throw ArgumentError('Invalid language code.');
      }
      profile.preferredLanguage = trimmed;
    }

    profile.updatedAt = DateTime.now().toUtc();
    return UserProfile.db.updateRow(session, profile);
  }

  /// Returns XP, level, rank, achievements, and earned site titles.
  Future<PlayerProgress> getMyProgress(Session session) async {
    final profile = await requireUserProfile(session);
    return _ensurePlayerProgress(session, profile.id!);
  }

  /// Returns aggregated player statistics including submission totals.
  Future<PlayerStats> getMyStats(Session session) async {
    final profile = await requireUserProfile(session);
    final progress = await _ensurePlayerProgress(session, profile.id!);

    final totalSubmissions = await ChallengeSubmission.db.count(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
    );
    final approvedSubmissions = await ChallengeSubmission.db.count(
      session,
      where: (t) =>
          t.userProfileId.equals(profile.id!) &
          t.verificationStatus.equals(SubmissionStatus.approved),
    );

    return PlayerStats(
      userProfileId: profile.id!,
      username: profile.username,
      displayName: profile.displayName,
      totalXp: progress.totalXp,
      level: progress.level,
      rankTitle: progress.rankTitle,
      selectedTitle: progress.selectedTitle,
      unlockedTitlesJson: progress.unlockedTitlesJson,
      sitesDiscoveredCount: progress.sitesDiscoveredCount,
      challengesCompletedCount: progress.challengesCompletedCount,
      expeditionsCompletedCount: progress.expeditionsCompletedCount,
      achievementsJson: progress.achievementsJson,
      siteTitlesJson: progress.siteTitlesJson,
      totalSubmissions: totalSubmissions,
      approvedSubmissions: approvedSubmissions,
    );
  }

  /// Selects an unlocked title for the authenticated player's profile.
  Future<PlayerProgress> selectTitle(
    Session session,
    String title,
  ) async {
    final profile = await requireUserProfile(session);
    final trimmed = title.trim();
    return session.db.transaction((transaction) async {
      final progress = await PlayerProgress.db.findFirstRow(
        session,
        where: (t) => t.userProfileId.equals(profile.id!),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (progress == null) {
        throw StateError('Player progress not initialized.');
      }
      var unlocked = <String>['Novice Explorer'];
      try {
        final decoded = jsonDecode(progress.unlockedTitlesJson);
        if (decoded is List) {
          unlocked = decoded.map((e) => e.toString()).toList();
        }
      } catch (_) {}
      if (!unlocked.contains(trimmed)) {
        throw StateError('Title "$trimmed" is not unlocked yet.');
      }
      progress
        ..selectedTitle = trimmed
        ..updatedAt = DateTime.now().toUtc();
      return PlayerProgress.db.updateRow(
        session,
        progress,
        transaction: transaction,
      );
    });
  }

  /// Returns global, weekly, or party-mate leaderboards ordered by XP.
  Future<List<LeaderboardEntry>> getLeaderboard(
    Session session, {
    String scope = 'global',
    int limit = 25,
  }) async {
    final profile = await requireUserProfile(session);
    final clampedLimit = limit.clamp(1, 100);
    final normalizedScope = scope.trim().toLowerCase();

    List<PlayerProgress> rows;
    if (normalizedScope == 'weekly') {
      final weekAgo = DateTime.now().toUtc().subtract(const Duration(days: 7));
      rows = await PlayerProgress.db.find(
        session,
        where: (t) => t.lastActivityAt >= weekAgo,
        orderBy: (t) => t.totalXp.desc(),
        limit: clampedLimit,
      );
    } else if (normalizedScope == 'party') {
      final myMemberships = await ExpeditionMember.db.find(
        session,
        where: (t) => t.userProfileId.equals(profile.id!),
      );
      final expIds = myMemberships.map((m) => m.expeditionId).toSet();
      final mateIds = <int>{profile.id!};
      if (expIds.isNotEmpty) {
        final mates = await ExpeditionMember.db.find(
          session,
          where: (t) => t.expeditionId.inSet(expIds),
        );
        mateIds.addAll(mates.map((m) => m.userProfileId));
      }
      rows = await PlayerProgress.db.find(
        session,
        where: (t) => t.userProfileId.inSet(mateIds),
        orderBy: (t) => t.totalXp.desc(),
        limit: clampedLimit,
      );
    } else {
      rows = await PlayerProgress.db.find(
        session,
        orderBy: (t) => t.totalXp.desc(),
        limit: clampedLimit,
      );
    }

    if (rows.isEmpty) return const [];
    final profileIds = rows.map((r) => r.userProfileId).toSet();
    final profiles = await UserProfile.db.find(
      session,
      where: (t) => t.id.inSet(profileIds),
    );
    final profileById = {
      for (final p in profiles)
        if (p.id != null) p.id!: p,
    };

    final entries = <LeaderboardEntry>[];
    var rank = 1;
    for (final r in rows) {
      final p = profileById[r.userProfileId];
      if (p == null) continue;
      entries.add(
        LeaderboardEntry(
          rank: rank++,
          userProfileId: r.userProfileId,
          username: p.username,
          displayName: p.displayName,
          selectedTitle: r.selectedTitle ?? r.rankTitle,
          totalXp: r.totalXp,
          level: r.level,
          challengesCompleted: r.challengesCompletedCount,
          expeditionsCompleted: r.expeditionsCompletedCount,
        ),
      );
    }
    return entries;
  }

  /// Returns completed expedition summaries for the authenticated player.
  Future<List<ExpeditionHistoryEntry>> getExpeditionHistory(
    Session session, {
    int limit = 20,
  }) async {
    final profile = await requireUserProfile(session);
    final memberships = await ExpeditionMember.db.find(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
    );
    if (memberships.isEmpty) return const [];

    final expIds = memberships.map((m) => m.expeditionId).toSet();
    final completedExps = await Expedition.db.find(
      session,
      where: (t) =>
          t.id.inSet(expIds) & t.status.equals(ExpeditionStatus.completed),
      orderBy: (t) => t.endedAt.desc(),
      limit: limit.clamp(1, 50),
    );
    if (completedExps.isEmpty) return const [];

    final results = <ExpeditionHistoryEntry>[];
    for (final exp in completedExps) {
      final allMembers = await ExpeditionMember.db.find(
        session,
        where: (t) => t.expeditionId.equals(exp.id!),
        orderBy: (t) => t.score.desc(),
      );
      var myScore = 0;
      var myRank = 1;
      for (var i = 0; i < allMembers.length; i++) {
        if (allMembers[i].userProfileId == profile.id!) {
          myScore = allMembers[i].score;
          myRank = i + 1;
          break;
        }
      }

      final dests = await ExpeditionDestination.db.find(
        session,
        where: (t) =>
            t.expeditionId.equals(exp.id!) & t.isSelected.equals(true),
        include: ExpeditionDestination.include(
          heritageSite: HeritageSite.include(),
        ),
        orderBy: (t) => t.orderIndex,
      );
      final siteNames = dests
          .map((d) => d.heritageSite?.name ?? 'Site #${d.heritageSiteId}')
          .toList();

      final guesses = await ExpeditionGeoGuess.db.find(
        session,
        where: (t) =>
            t.expeditionId.equals(exp.id!) &
            t.userProfileId.equals(profile.id!),
      );
      final correctCount = guesses.where((g) => g.isCorrect).length;

      results.add(
        ExpeditionHistoryEntry(
          expeditionId: exp.id!,
          title: exp.title,
          roomCode: exp.roomCode,
          sitesVisitedCount: siteNames.isNotEmpty ? siteNames.length : 1,
          siteNames: siteNames,
          myScore: myScore,
          myRank: myRank,
          totalMembers: allMembers.length,
          geoGuessesCount: guesses.length,
          geoCorrectCount: correctCount,
          completedAt: exp.endedAt ?? exp.updatedAt,
        ),
      );
    }
    return results;
  }

  Future<PlayerProgress> _ensurePlayerProgress(
    Session session,
    int userProfileId,
  ) async {
    final existing = await PlayerProgress.db.findFirstRow(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );
    if (existing != null) return existing;

    final now = DateTime.now().toUtc();
    return PlayerProgress.db.insertRow(
      session,
      PlayerProgress(
        userProfileId: userProfileId,
        totalXp: 0,
        level: 1,
        rankTitle: 'Novice Explorer',
        sitesDiscoveredCount: 0,
        challengesCompletedCount: 0,
        expeditionsCompletedCount: 0,
        achievementsJson: '[]',
        siteTitlesJson: '{}',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }
}
