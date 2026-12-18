import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../utils/xp_utils.dart';

/// Immutable achievement catalog definition.
class AchievementDefinition {
  final String id;
  final String name;
  final String description;
  final String icon;
  final int xpReward;

  const AchievementDefinition({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.xpReward,
  });
}

/// Evaluates and unlocks achievements, titles, levels, and XP idempotently
/// inside an active [PlayerProgress] row lock transaction.
class ProgressionService {
  const ProgressionService._();

  static const List<AchievementDefinition> catalog = [
    AchievementDefinition(
      id: 'first_discovery',
      name: 'First Discovery',
      description: 'Complete your first heritage challenge or site discovery.',
      icon: 'explore',
      xpReward: 25,
    ),
    AchievementDefinition(
      id: 'perfect_quiz',
      name: 'Perfect Quiz',
      description: 'Complete 3 verified heritage challenges.',
      icon: 'quiz',
      xpReward: 50,
    ),
    AchievementDefinition(
      id: 'history_enthusiast',
      name: 'History Enthusiast',
      description: 'Complete 5 verified heritage challenges.',
      icon: 'menu_book',
      xpReward: 50,
    ),
    AchievementDefinition(
      id: 'geoguessr_expert',
      name: 'GeoGuessr Expert',
      description: 'Pin a heritage monument within 1.0 km in GeoGuessr.',
      icon: 'pin_drop',
      xpReward: 75,
    ),
    AchievementDefinition(
      id: 'heritage_explorer',
      name: 'Heritage Explorer',
      description: 'Reach Explorer Level 3.',
      icon: 'military_tech',
      xpReward: 50,
    ),
    AchievementDefinition(
      id: 'expedition_champion',
      name: 'Expedition Champion',
      description: 'Complete a multiplayer heritage expedition.',
      icon: 'emoji_events',
      xpReward: 100,
    ),
    AchievementDefinition(
      id: 'india_explorer',
      name: 'India Explorer',
      description: 'Discover 3 or more distinct Indian heritage sites.',
      icon: 'public',
      xpReward: 150,
    ),
  ];

  static const List<String> allTitles = [
    'Novice Explorer',
    'Heritage Explorer',
    'Monument Detective',
    'Geography Genius',
    'History Master',
    'Expedition Champion',
  ];

  /// Evaluates milestones and updates [progress] in-place (caller saves row).
  static Future<void> evaluateAndUpdate(
    Session session,
    PlayerProgress progress, {
    Transaction? transaction,
    DateTime? now,
  }) async {
    final ts = (now ?? DateTime.now()).toUtc();
    final userProfileId = progress.userProfileId;

    // Count distinct discovered sites from approved challenge submissions and
    // accurate expedition GeoGuessr pins.
    final approvedSubs = await ChallengeSubmission.db.find(
      session,
      where: (t) =>
          t.userProfileId.equals(userProfileId) &
          t.verificationStatus.equals(SubmissionStatus.approved),
      transaction: transaction,
    );
    final challengeIds = approvedSubs.map((s) => s.challengeId).toSet();
    final discoveredSiteIds = <int>{};
    if (challengeIds.isNotEmpty) {
      final challenges = await Challenge.db.find(
        session,
        where: (t) => t.id.inSet(challengeIds),
        transaction: transaction,
      );
      discoveredSiteIds.addAll(challenges.map((c) => c.heritageSiteId));
    }

    final correctGeoGuesses = await ExpeditionGeoGuess.db.find(
      session,
      where: (t) =>
          t.userProfileId.equals(userProfileId) & t.isCorrect.equals(true),
      transaction: transaction,
    );
    discoveredSiteIds.addAll(correctGeoGuesses.map((g) => g.heritageSiteId));

    if (discoveredSiteIds.length > progress.sitesDiscoveredCount) {
      progress.sitesDiscoveredCount = discoveredSiteIds.length;
    }

    final existingAchievements = _parseAchievements(progress.achievementsJson);
    final unlockedIds = existingAchievements
        .map((e) => e['id']?.toString())
        .whereType<String>()
        .toSet();

    // Check conditions against current stats.
    final currentLevel = computeLevelFromXp(progress.totalXp);
    final conditions = <String, bool>{
      'first_discovery':
          progress.challengesCompletedCount >= 1 ||
          progress.sitesDiscoveredCount >= 1,
      'perfect_quiz': progress.challengesCompletedCount >= 3,
      'history_enthusiast': progress.challengesCompletedCount >= 5,
      'geoguessr_expert': correctGeoGuesses.isNotEmpty,
      'heritage_explorer': currentLevel >= 3,
      'expedition_champion': progress.expeditionsCompletedCount >= 1,
      'india_explorer': progress.sitesDiscoveredCount >= 3,
    };

    var bonusXp = 0;
    for (final def in catalog) {
      if ((conditions[def.id] ?? false) && !unlockedIds.contains(def.id)) {
        unlockedIds.add(def.id);
        bonusXp += def.xpReward;
        existingAchievements.add({
          'id': def.id,
          'name': def.name,
          'description': def.description,
          'icon': def.icon,
          'xpReward': def.xpReward,
          'unlockedAt': ts.toIso8601String(),
        });
      }
    }

    if (bonusXp > 0) {
      progress.totalXp += bonusXp;
    }
    progress.level = computeLevelFromXp(progress.totalXp);
    progress.rankTitle = computeRankTitle(progress.level);
    progress.achievementsJson = jsonEncode(existingAchievements);

    // Unlock titles based on achievements and levels.
    final titles = _parseTitles(progress.unlockedTitlesJson);
    void unlockTitle(String title, bool condition) {
      if (condition && !titles.contains(title)) {
        titles.add(title);
      }
    }

    unlockTitle('Novice Explorer', true);
    unlockTitle(
      'Heritage Explorer',
      progress.level >= 2 || unlockedIds.contains('first_discovery'),
    );
    unlockTitle(
      'Monument Detective',
      unlockedIds.contains('history_enthusiast'),
    );
    unlockTitle('Geography Genius', unlockedIds.contains('geoguessr_expert'));
    unlockTitle(
      'History Master',
      progress.level >= 5 || unlockedIds.contains('india_explorer'),
    );
    unlockTitle(
      'Expedition Champion',
      unlockedIds.contains('expedition_champion'),
    );

    progress.unlockedTitlesJson = jsonEncode(titles);
    progress.selectedTitle ??= titles.last;
    progress.updatedAt = ts;
  }

  static List<Map<String, dynamic>> _parseAchievements(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((e) {
          if (e is Map<String, dynamic>) return e;
          if (e is Map) return Map<String, dynamic>.from(e);
          final id = e.toString();
          return <String, dynamic>{'id': id, 'name': id};
        }).toList();
      }
    } catch (_) {}
    return [];
  }

  static List<String> _parseTitles(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).toList();
      }
    } catch (_) {}
    return ['Novice Explorer'];
  }
}
