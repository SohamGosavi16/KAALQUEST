import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Channel name for real-time expedition events.
String expeditionChannelName(int expeditionId) => 'expedition:$expeditionId';

/// Loads public-safe destination itinerary & voting info for an expedition.
Future<List<ExpeditionDestinationInfo>> loadExpeditionDestinations(
  Session session,
  int expeditionId, {
  required int currentProfileId,
}) async {
  final rows = await ExpeditionDestination.db.find(
    session,
    where: (t) => t.expeditionId.equals(expeditionId),
    include: ExpeditionDestination.include(
      heritageSite: HeritageSite.include(),
    ),
    orderBy: (t) => t.orderIndex,
  );
  if (rows.isEmpty) return const [];

  final suggesterIds = rows.map((r) => r.suggestedByProfileId).toSet();
  final profiles = await UserProfile.db.find(
    session,
    where: (t) => t.id.inSet(suggesterIds),
  );
  final usernameById = {
    for (final p in profiles)
      if (p.id != null) p.id!: p.username,
  };

  final enrichments = await HeritageEnrichment.db.find(
    session,
    where: (t) => t.heritageSiteId.inSet(
      rows.map((r) => r.heritageSiteId).toSet(),
    ),
  );
  // Note: thumbnails come from WikimediaCommons / enrichment when available;
  // keep DB-only lookup fast without blocking destination loads on HTTP.
  final _ = enrichments;

  final result = rows.map((r) {
    final site = r.heritageSite;
    var voters = <int>[];
    try {
      final decoded = jsonDecode(r.voterIdsJson);
      if (decoded is List) {
        voters = decoded.map((e) => (e as num).toInt()).toList();
      }
    } catch (_) {}
    return ExpeditionDestinationInfo(
      id: r.id!,
      expeditionId: r.expeditionId,
      heritageSiteId: r.heritageSiteId,
      siteName: site?.name ?? 'Heritage Site #${r.heritageSiteId}',
      city: site?.city ?? '',
      state: site?.state ?? '',
      description: site?.description ?? '',
      thumbnailUrl: null,
      suggestedByProfileId: r.suggestedByProfileId,
      suggestedByUsername: usernameById[r.suggestedByProfileId] ?? 'Explorer',
      isSelected: r.isSelected,
      orderIndex: r.orderIndex,
      voteCount: voters.length,
      votedByMe: voters.contains(currentProfileId),
    );
  }).toList();

  result.sort((a, b) {
    if (a.isSelected != b.isSelected) return a.isSelected ? -1 : 1;
    if (a.isSelected) return a.orderIndex.compareTo(b.orderIndex);
    return b.voteCount.compareTo(a.voteCount);
  });
  return result;
}

/// Loads or creates the initial [ExpeditionState] for an expedition.
Future<ExpeditionState> loadOrInitExpeditionState(
  Session session,
  Expedition expedition,
) async {
  final existing = await ExpeditionState.db.findFirstRow(
    session,
    where: (t) => t.expeditionId.equals(expedition.id!),
  );
  if (existing != null) return existing;
  final now = DateTime.now().toUtc();
  return ExpeditionState.db.insertRow(
    session,
    ExpeditionState(
      expeditionId: expedition.id!,
      stage: expedition.status == ExpeditionStatus.active
          ? ExpeditionStage.heritageIntro
          : ExpeditionStage.lobby,
      currentDestinationIndex: 0,
      currentHeritageSiteId: expedition.heritageSiteId,
      currentChallengeIndex: 0,
      stageStartedAt: now,
      updatedAt: now,
    ),
  );
}

/// Loads public-safe leaderboard/member info sorted by score descending.
Future<List<ExpeditionMemberInfo>> loadExpeditionMembers(
  Session session,
  int expeditionId, {
  bool activeOnly = true,
}) async {
  final members = await ExpeditionMember.db.find(
    session,
    where: (t) => activeOnly
        ? t.expeditionId.equals(expeditionId) & t.isActive.equals(true)
        : t.expeditionId.equals(expeditionId),
    include: ExpeditionMember.include(
      userProfile: UserProfile.include(),
    ),
    orderBy: (t) => t.score.desc(),
  );

  return members.map((m) {
    final profile = m.userProfile;
    return ExpeditionMemberInfo(
      id: m.id!,
      expeditionId: m.expeditionId,
      userProfileId: m.userProfileId,
      username: profile?.username ?? 'unknown',
      displayName: profile?.displayName ?? 'Explorer',
      avatarStoragePath: profile?.avatarStoragePath,
      role: m.role,
      isActive: m.isActive,
      score: m.score,
      joinedAt: m.joinedAt,
    );
  }).toList();
}

/// Posts a real-time [ExpeditionEvent] to the expedition channel.
Future<void> publishExpeditionEvent(
  Session session,
  ExpeditionEvent event,
) async {
  await session.messages.postMessage(
    expeditionChannelName(event.expeditionId),
    event,
  );
}
