import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/mapillary_service.dart';
import '../services/progression_service.dart';
import '../services/wikimedia_commons_service.dart';
import '../utils/auth_utils.dart';
import '../utils/expedition_events.dart';
import '../utils/geo_utils.dart';
import '../utils/xp_utils.dart';

/// Manages multiplayer expeditions, membership, lifecycle, and live streams.
class ExpeditionEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const _roomCodeChars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  static final _random = Random.secure();
  // Ephemeral in-memory last ping timestamp per (expeditionId, userProfileId)
  // for single-node stale/duplicate suppression without persisting GPS history.
  static final Map<String, ({DateTime at, double lat, double lon})> _lastPings =
      {};
  static final Map<int, Map<int, String>> _onlineMembers = {};
  static const _minLocationInterval = Duration(seconds: 2);
  static const _minMoveMeters = 1.5;
  static const double geoGuessCorrectThresholdKm = 1.0;

  /// Creates an expedition room with a unique room code and registers host.
  Future<ExpeditionDetails> createExpedition(
    Session session, {
    required int heritageSiteId,
    required String title,
    int maxMembers = 6,
    bool isPublic = false,
  }) async {
    if (heritageSiteId <= 0) {
      throw ArgumentError('heritageSiteId must be a positive integer.');
    }
    final profile = await requireUserProfile(session);
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty || trimmedTitle.length > 100) {
      throw ArgumentError('Title must be between 1 and 100 characters.');
    }
    if (maxMembers < 1 || maxMembers > 20) {
      throw ArgumentError('maxMembers must be between 1 and 20.');
    }

    final site = await HeritageSite.db.findFirstRow(
      session,
      where: (t) => t.id.equals(heritageSiteId) & t.isActive.equals(true),
    );
    if (site == null) {
      throw HeritageSiteNotFoundException(
        message: 'Heritage site #$heritageSiteId was not found or is inactive.',
        heritageSiteId: heritageSiteId,
      );
    }

    final roomCode = await _generateUniqueRoomCode(session);
    final now = DateTime.now().toUtc();

    final expedition = await session.db.transaction((transaction) async {
      final created = await Expedition.db.insertRow(
        session,
        Expedition(
          roomCode: roomCode,
          title: trimmedTitle,
          heritageSiteId: heritageSiteId,
          hostId: profile.id!,
          status: ExpeditionStatus.lobby,
          maxMembers: maxMembers,
          isPublic: isPublic,
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await ExpeditionMember.db.insertRow(
        session,
        ExpeditionMember(
          expeditionId: created.id!,
          userProfileId: profile.id!,
          role: ExpeditionMemberRole.host,
          isActive: true,
          score: 0,
          joinedAt: now,
        ),
        transaction: transaction,
      );

      await ExpeditionDestination.db.insertRow(
        session,
        ExpeditionDestination(
          expeditionId: created.id!,
          heritageSiteId: heritageSiteId,
          suggestedByProfileId: profile.id!,
          isSelected: true,
          orderIndex: 0,
          voterIdsJson: jsonEncode([profile.id!]),
          createdAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      await ExpeditionState.db.insertRow(
        session,
        ExpeditionState(
          expeditionId: created.id!,
          stage: ExpeditionStage.lobby,
          currentDestinationIndex: 0,
          currentHeritageSiteId: heritageSiteId,
          currentChallengeIndex: 0,
          stageStartedAt: now,
          updatedAt: now,
        ),
        transaction: transaction,
      );

      return created;
    });

    final members = await loadExpeditionMembers(session, expedition.id!);
    final destinations = await loadExpeditionDestinations(
      session,
      expedition.id!,
      currentProfileId: profile.id!,
    );
    final gameState = await loadOrInitExpeditionState(session, expedition);
    return ExpeditionDetails(
      expedition: expedition,
      members: members,
      destinations: destinations,
      gameState: gameState,
    );
  }

  /// Joins an expedition using its room code with duplicate/capacity checks.
  Future<ExpeditionDetails> joinExpedition(
    Session session,
    String roomCode,
  ) async {
    final profile = await requireUserProfile(session);
    final normalizedCode = roomCode.trim().toUpperCase();
    if (normalizedCode.length != 6) {
      throw ArgumentError('Invalid room code format.');
    }

    final now = DateTime.now().toUtc();
    final expedition = await session.db.transaction((transaction) async {
      final found = await Expedition.db.findFirstRow(
        session,
        where: (t) => t.roomCode.equals(normalizedCode),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (found == null) {
        throw StateError('Expedition room code not found.');
      }
      if (found.status != ExpeditionStatus.lobby &&
          found.status != ExpeditionStatus.active) {
        throw StateError('This expedition is not open for joining.');
      }

      final existingMember = await ExpeditionMember.db.findFirstRow(
        session,
        where: (t) =>
            t.expeditionId.equals(found.id!) &
            t.userProfileId.equals(profile.id!),
        transaction: transaction,
      );
      if (existingMember != null && existingMember.isActive) {
        throw StateError(
          'You are already an active member of this expedition.',
        );
      }

      final activeCount = await ExpeditionMember.db.count(
        session,
        where: (t) =>
            t.expeditionId.equals(found.id!) & t.isActive.equals(true),
        transaction: transaction,
      );
      if (activeCount >= found.maxMembers) {
        throw StateError('This expedition has reached its maximum capacity.');
      }

      if (existingMember != null) {
        existingMember
          ..isActive = true
          ..leftAt = null
          ..joinedAt = now;
        await ExpeditionMember.db.updateRow(
          session,
          existingMember,
          transaction: transaction,
        );
      } else {
        await ExpeditionMember.db.insertRow(
          session,
          ExpeditionMember(
            expeditionId: found.id!,
            userProfileId: profile.id!,
            role: ExpeditionMemberRole.member,
            isActive: true,
            score: 0,
            joinedAt: now,
          ),
          transaction: transaction,
        );
      }
      return found;
    });

    final members = await loadExpeditionMembers(session, expedition.id!);
    final destinations = await loadExpeditionDestinations(
      session,
      expedition.id!,
      currentProfileId: profile.id!,
    );
    final gameState = await loadOrInitExpeditionState(session, expedition);
    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.memberJoined,
        expeditionId: expedition.id!,
        userProfileId: profile.id!,
        username: profile.username,
        leaderboard: members,
        destinations: destinations,
        gameState: gameState,
        timestamp: now,
      ),
    );

    return ExpeditionDetails(
      expedition: expedition,
      members: members,
      destinations: destinations,
      gameState: gameState,
    );
  }

  /// Returns expedition details and members for authorized callers.
  Future<ExpeditionDetails> getExpeditionDetails(
    Session session,
    int expeditionId,
  ) async {
    final profile = await requireUserProfile(session);
    final expedition = await Expedition.db.findById(session, expeditionId);
    if (expedition == null) {
      throw StateError('Expedition not found.');
    }

    final isMember = await _isMember(session, expeditionId, profile.id!);
    if (!isMember && !expedition.isPublic) {
      throw StateError('You are not authorized to view this expedition.');
    }

    final members = await loadExpeditionMembers(session, expeditionId);
    final destinations = await loadExpeditionDestinations(
      session,
      expeditionId,
      currentProfileId: profile.id!,
    );
    final gameState = await loadOrInitExpeditionState(session, expedition);
    return ExpeditionDetails(
      expedition: expedition,
      members: members,
      destinations: destinations,
      gameState: gameState,
    );
  }

  /// Allows any active expedition member to suggest an active heritage site.
  Future<List<ExpeditionDestinationInfo>> suggestDestination(
    Session session, {
    required int expeditionId,
    required int heritageSiteId,
  }) async {
    final profile = await requireUserProfile(session);
    final isMember = await _isMember(
      session,
      expeditionId,
      profile.id!,
      activeOnly: true,
    );
    if (!isMember) {
      throw StateError(
        'Only active expedition members can suggest destinations.',
      );
    }
    final expedition = await Expedition.db.findById(session, expeditionId);
    if (expedition == null || expedition.status != ExpeditionStatus.lobby) {
      throw StateError('Destinations can only be suggested in the lobby.');
    }
    final site = await HeritageSite.db.findFirstRow(
      session,
      where: (t) => t.id.equals(heritageSiteId) & t.isActive.equals(true),
    );
    if (site == null) {
      throw HeritageSiteNotFoundException(
        message: 'Heritage site #$heritageSiteId was not found or is inactive.',
        heritageSiteId: heritageSiteId,
      );
    }

    final existing = await ExpeditionDestination.db.findFirstRow(
      session,
      where: (t) =>
          t.expeditionId.equals(expeditionId) &
          t.heritageSiteId.equals(heritageSiteId),
    );
    if (existing != null) {
      throw StateError('This heritage site has already been suggested.');
    }

    final now = DateTime.now().toUtc();
    await ExpeditionDestination.db.insertRow(
      session,
      ExpeditionDestination(
        expeditionId: expeditionId,
        heritageSiteId: heritageSiteId,
        suggestedByProfileId: profile.id!,
        isSelected: false,
        orderIndex: 99,
        voterIdsJson: jsonEncode([profile.id!]),
        createdAt: now,
        updatedAt: now,
      ),
    );

    final destinations = await loadExpeditionDestinations(
      session,
      expeditionId,
      currentProfileId: profile.id!,
    );
    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.itineraryUpdated,
        expeditionId: expeditionId,
        userProfileId: profile.id!,
        username: profile.username,
        destinations: destinations,
        message: '${profile.username} suggested ${site.name}.',
        timestamp: now,
      ),
    );
    return destinations;
  }

  /// Toggles the current player's vote on a suggested/selected destination.
  Future<List<ExpeditionDestinationInfo>> toggleDestinationVote(
    Session session, {
    required int expeditionId,
    required int heritageSiteId,
  }) async {
    final profile = await requireUserProfile(session);
    final isMember = await _isMember(
      session,
      expeditionId,
      profile.id!,
      activeOnly: true,
    );
    if (!isMember) {
      throw StateError('Only active expedition members can vote.');
    }

    final now = DateTime.now().toUtc();
    await session.db.transaction((transaction) async {
      final row = await ExpeditionDestination.db.findFirstRow(
        session,
        where: (t) =>
            t.expeditionId.equals(expeditionId) &
            t.heritageSiteId.equals(heritageSiteId),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (row == null) {
        throw StateError('Destination suggestion not found.');
      }
      var voters = <int>[];
      try {
        final decoded = jsonDecode(row.voterIdsJson);
        if (decoded is List) {
          voters = decoded.map((e) => (e as num).toInt()).toList();
        }
      } catch (_) {}
      if (voters.contains(profile.id!)) {
        voters.remove(profile.id!);
      } else {
        voters.add(profile.id!);
      }
      row
        ..voterIdsJson = jsonEncode(voters)
        ..updatedAt = now;
      await ExpeditionDestination.db.updateRow(
        session,
        row,
        transaction: transaction,
      );
    });

    final destinations = await loadExpeditionDestinations(
      session,
      expeditionId,
      currentProfileId: profile.id!,
    );
    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.itineraryUpdated,
        expeditionId: expeditionId,
        userProfileId: profile.id!,
        username: profile.username,
        destinations: destinations,
        timestamp: now,
      ),
    );
    return destinations;
  }

  /// Allows the host to confirm and reorder the selected itinerary (1+ sites).
  Future<List<ExpeditionDestinationInfo>> confirmItinerary(
    Session session, {
    required int expeditionId,
    required List<int> orderedSiteIds,
  }) async {
    final profile = await requireUserProfile(session);
    final expedition = await _requireHostExpedition(
      session,
      expeditionId,
      profile.id!,
    );
    if (expedition.status != ExpeditionStatus.lobby) {
      throw StateError('Itinerary can only be edited in the lobby.');
    }
    if (orderedSiteIds.isEmpty) {
      throw ArgumentError('Select at least one heritage destination.');
    }
    final uniqueIds = orderedSiteIds.toSet().toList();
    if (uniqueIds.length != orderedSiteIds.length) {
      throw ArgumentError('Duplicate heritage destinations are not allowed.');
    }

    final activeSites = await HeritageSite.db.find(
      session,
      where: (t) => t.id.inSet(uniqueIds.toSet()) & t.isActive.equals(true),
    );
    if (activeSites.length != uniqueIds.length) {
      throw StateError(
        'One or more selected heritage sites are invalid or inactive.',
      );
    }

    final now = DateTime.now().toUtc();
    await session.db.transaction((transaction) async {
      final existing = await ExpeditionDestination.db.find(
        session,
        where: (t) => t.expeditionId.equals(expeditionId),
        transaction: transaction,
      );
      final bySiteId = {for (final d in existing) d.heritageSiteId: d};

      // Unselect everything first.
      for (final d in existing) {
        if (!uniqueIds.contains(d.heritageSiteId)) {
          d
            ..isSelected = false
            ..orderIndex = 99
            ..updatedAt = now;
          await ExpeditionDestination.db.updateRow(
            session,
            d,
            transaction: transaction,
          );
        }
      }

      // Select and order confirmed stops.
      for (var i = 0; i < uniqueIds.length; i++) {
        final siteId = uniqueIds[i];
        final row = bySiteId[siteId];
        if (row != null) {
          row
            ..isSelected = true
            ..orderIndex = i
            ..updatedAt = now;
          await ExpeditionDestination.db.updateRow(
            session,
            row,
            transaction: transaction,
          );
        } else {
          await ExpeditionDestination.db.insertRow(
            session,
            ExpeditionDestination(
              expeditionId: expeditionId,
              heritageSiteId: siteId,
              suggestedByProfileId: profile.id!,
              isSelected: true,
              orderIndex: i,
              voterIdsJson: jsonEncode([profile.id!]),
              createdAt: now,
              updatedAt: now,
            ),
            transaction: transaction,
          );
        }
      }

      expedition
        ..heritageSiteId = uniqueIds.first
        ..updatedAt = now;
      await Expedition.db.updateRow(
        session,
        expedition,
        transaction: transaction,
      );

      final state = await ExpeditionState.db.findFirstRow(
        session,
        where: (t) => t.expeditionId.equals(expeditionId),
        transaction: transaction,
      );
      if (state != null) {
        state
          ..currentDestinationIndex = 0
          ..currentHeritageSiteId = uniqueIds.first
          ..updatedAt = now;
        await ExpeditionState.db.updateRow(
          session,
          state,
          transaction: transaction,
        );
      }
    });

    final destinations = await loadExpeditionDestinations(
      session,
      expeditionId,
      currentProfileId: profile.id!,
    );
    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.itineraryUpdated,
        expeditionId: expeditionId,
        userProfileId: profile.id!,
        username: profile.username,
        destinations: destinations,
        message: 'Host confirmed ${uniqueIds.length} destination(s).',
        timestamp: now,
      ),
    );
    return destinations;
  }

  /// Allows the host to transition an expedition from lobby to active.
  Future<Expedition> startExpedition(
    Session session,
    int expeditionId,
  ) async {
    final profile = await requireUserProfile(session);
    final expedition = await _requireHostExpedition(
      session,
      expeditionId,
      profile.id!,
    );
    if (expedition.status != ExpeditionStatus.lobby) {
      throw StateError('Only expeditions in lobby status can be started.');
    }

    final now = DateTime.now().toUtc();
    expedition
      ..status = ExpeditionStatus.active
      ..startedAt = now
      ..updatedAt = now;
    final updated = await Expedition.db.updateRow(session, expedition);

    final selectedDests = await ExpeditionDestination.db.find(
      session,
      where: (t) =>
          t.expeditionId.equals(expeditionId) & t.isSelected.equals(true),
      orderBy: (t) => t.orderIndex,
    );
    final firstSiteId = selectedDests.isNotEmpty
        ? selectedDests.first.heritageSiteId
        : updated.heritageSiteId;
    final activeSite = await HeritageSite.db.findFirstRow(
      session,
      where: (t) => t.id.equals(firstSiteId) & t.isActive.equals(true),
    );
    if (activeSite == null) {
      throw StateError(
        'Expedition requires at least one active heritage destination.',
      );
    }

    session.log(
      '[Expedition] startExpedition expId=$expeditionId hostProfileId=${profile.id} firstSiteId=$firstSiteId',
    );

    final state = await loadOrInitExpeditionState(session, updated);
    state
      ..stage = ExpeditionStage.heritageIntro
      ..currentDestinationIndex = 0
      ..currentHeritageSiteId = firstSiteId
      ..currentChallengeId = null
      ..currentChallengeIndex = 0
      ..stageStartedAt = now
      ..stageDataJson = null
      ..updatedAt = now;
    final savedState = await ExpeditionState.db.updateRow(session, state);

    _clearExpeditionPings(expeditionId);
    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.statusChanged,
        expeditionId: expeditionId,
        status: updated.status,
        userProfileId: profile.id!,
        username: profile.username,
        gameState: savedState,
        timestamp: now,
      ),
    );
    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.stageChanged,
        expeditionId: expeditionId,
        userProfileId: profile.id!,
        username: profile.username,
        gameState: savedState,
        message: 'Expedition started!',
        timestamp: now,
      ),
    );
    return updated;
  }

  /// Host-controlled server-authoritative progression through expedition stages.
  Future<ExpeditionState> advanceStage(
    Session session, {
    required int expeditionId,
    ExpeditionStage? targetStage,
  }) async {
    final profile = await requireUserProfile(session);
    final expedition = await _requireHostExpedition(
      session,
      expeditionId,
      profile.id!,
    );
    if (expedition.status == ExpeditionStatus.completed ||
        expedition.status == ExpeditionStatus.cancelled) {
      throw StateError('Expedition has already ended.');
    }

    final state = await loadOrInitExpeditionState(session, expedition);
    final selectedDests = await ExpeditionDestination.db.find(
      session,
      where: (t) =>
          t.expeditionId.equals(expeditionId) & t.isSelected.equals(true),
      orderBy: (t) => t.orderIndex,
    );
    final destSiteIds = selectedDests.isNotEmpty
        ? selectedDests.map((d) => d.heritageSiteId).toList()
        : [expedition.heritageSiteId];

    var destIndex = state.currentDestinationIndex.clamp(
      0,
      destSiteIds.length - 1,
    );
    var siteId = destSiteIds[destIndex];
    var nextStage = targetStage ?? _nextStageFor(state.stage);
    var nextChallengeIndex = state.currentChallengeIndex;
    int? nextChallengeId = state.currentChallengeId;
    String? nextStageDataJson = state.stageDataJson;
    final now = DateTime.now().toUtc();

    if (targetStage == null && state.stage == ExpeditionStage.teamQuiz) {
      // Advance through up to 3 quiz/riddle challenges for this site before geoguessr.
      final siteChallenges = await _loadSiteQuizChallenges(session, siteId);
      if (state.currentChallengeIndex + 1 < siteChallenges.length) {
        nextStage = ExpeditionStage.teamQuiz;
        nextChallengeIndex = state.currentChallengeIndex + 1;
        nextChallengeId = siteChallenges[nextChallengeIndex].id;
        nextStageDataJson = jsonEncode({
          'roundNumber': nextChallengeIndex + 1,
          'totalQuestions': siteChallenges.length,
          'roundExpiresAt': now
              .add(const Duration(seconds: 30))
              .toIso8601String(),
          'answeredProfileIds': <int>[],
          'revealed': false,
        });
      } else {
        nextStage = ExpeditionStage.geoguessr;
      }
    }

    if (nextStage == ExpeditionStage.teamQuiz &&
        state.stage != ExpeditionStage.teamQuiz) {
      final siteChallenges = await _loadSiteQuizChallenges(session, siteId);
      if (siteChallenges.isEmpty) {
        nextStage = ExpeditionStage.geoguessr;
      } else {
        nextChallengeIndex = 0;
        nextChallengeId = siteChallenges.first.id;
        nextStageDataJson = jsonEncode({
          'roundNumber': 1,
          'totalQuestions': siteChallenges.length,
          'roundExpiresAt': now
              .add(const Duration(seconds: 30))
              .toIso8601String(),
          'answeredProfileIds': <int>[],
          'revealed': false,
        });
      }
    }

    if (nextStage == ExpeditionStage.geoguessr) {
      nextChallengeId = null;
      nextStageDataJson = await _buildGeoGuessStageData(session, siteId, now);
    } else if (nextStage == ExpeditionStage.siteResults) {
      final site = await HeritageSite.db.findById(session, siteId);
      nextStageDataJson = jsonEncode({
        'siteName': site?.name ?? 'Heritage Site',
        'siteDescription': site?.description,
        'unescoCategory': site?.unescoCategory,
        'country': site?.country,
        'yearInscribed': site?.yearInscribed,
        'actualLatitude': site?.latitude,
        'actualLongitude': site?.longitude,
      });
    } else if (nextStage == ExpeditionStage.nextSite) {
      if (destIndex + 1 >= destSiteIds.length) {
        nextStage = ExpeditionStage.completed;
      } else {
        destIndex = destIndex + 1;
        siteId = destSiteIds[destIndex];
        nextStage = ExpeditionStage.heritageIntro;
        nextChallengeId = null;
        nextChallengeIndex = 0;
        nextStageDataJson = null;
      }
    } else if (nextStage == ExpeditionStage.heritageIntro ||
        nextStage == ExpeditionStage.heritageVideo ||
        nextStage == ExpeditionStage.historicalDiscovery) {
      nextChallengeId = null;
      nextStageDataJson = null;
    }

    state
      ..stage = nextStage
      ..currentDestinationIndex = destIndex
      ..currentHeritageSiteId = siteId
      ..currentChallengeId = nextChallengeId
      ..currentChallengeIndex = nextChallengeIndex
      ..stageStartedAt = now
      ..stageDataJson = nextStageDataJson
      ..updatedAt = now;

    final savedState = await ExpeditionState.db.updateRow(session, state);

    if (nextStage == ExpeditionStage.completed) {
      await endExpedition(session, expeditionId);
    }

    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.stageChanged,
        expeditionId: expeditionId,
        userProfileId: profile.id!,
        username: profile.username,
        gameState: savedState,
        message: 'Stage: ${savedState.stage.name}',
        timestamp: now,
      ),
    );
    return savedState;
  }

  /// Submits a synchronized team quiz answer during `teamQuiz` stage.
  Future<ChallengeSubmission> submitExpeditionQuizAnswer(
    Session session, {
    required int expeditionId,
    required int challengeId,
    required String answerText,
  }) async {
    final profile = await requireUserProfile(session);
    final isMember = await _isMember(
      session,
      expeditionId,
      profile.id!,
      activeOnly: true,
    );
    if (!isMember) {
      throw StateError('You are not an active member of this expedition.');
    }

    final state = await ExpeditionState.db.findFirstRow(
      session,
      where: (t) => t.expeditionId.equals(expeditionId),
    );
    if (state == null ||
        state.stage != ExpeditionStage.teamQuiz ||
        state.currentChallengeId != challengeId) {
      throw StateError('This quiz question is not currently active.');
    }

    final challenge = await Challenge.db.findFirstRow(
      session,
      where: (t) => t.id.equals(challengeId) & t.isActive.equals(true),
    );
    if (challenge == null) {
      throw StateError('Challenge not found or inactive.');
    }

    final trimmed = answerText.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Answer cannot be empty.');
    }

    final now = DateTime.now().toUtc();
    final expected = challenge.expectedAnswer?.trim().toLowerCase();
    final isCorrect =
        expected != null &&
        expected.isNotEmpty &&
        trimmed.toLowerCase() == expected;
    var awardedXp = 0;

    final submission = await session.db.transaction((transaction) async {
      final alreadyInExpedition = await ChallengeSubmission.db.findFirstRow(
        session,
        where: (t) =>
            t.expeditionId.equals(expeditionId) &
            t.challengeId.equals(challengeId) &
            t.userProfileId.equals(profile.id!),
        transaction: transaction,
      );
      if (alreadyInExpedition != null) {
        throw StateError('You already answered this expedition question.');
      }

      final progress = await PlayerProgress.db.findFirstRow(
        session,
        where: (t) => t.userProfileId.equals(profile.id!),
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );

      final alreadyApproved = await ChallengeSubmission.db.findFirstRow(
        session,
        where: (t) =>
            t.challengeId.equals(challengeId) &
            t.userProfileId.equals(profile.id!) &
            t.verificationStatus.equals(SubmissionStatus.approved),
        transaction: transaction,
      );

      if (isCorrect && alreadyApproved == null) {
        awardedXp = challenge.xpReward;
      }

      final inserted = await ChallengeSubmission.db.insertRow(
        session,
        ChallengeSubmission(
          challengeId: challengeId,
          userProfileId: profile.id!,
          expeditionId: expeditionId,
          answerText: trimmed,
          verificationStatus: isCorrect
              ? SubmissionStatus.approved
              : SubmissionStatus.rejected,
          verificationNotes: isCorrect
              ? (alreadyApproved == null
                    ? 'Correct! +${challenge.xpReward} XP'
                    : 'Correct! (Already completed previously; no duplicate XP)')
              : 'Incorrect answer.',
          explanation: challenge.explanation,
          sourceAttribution: challenge.sourceAttribution,
          correctAnswer: challenge.expectedAnswer,
          xpAwarded: awardedXp,
          submittedAt: now,
          verifiedAt: now,
        ),
        transaction: transaction,
      );

      if (isCorrect) {
        final member = await ExpeditionMember.db.findFirstRow(
          session,
          where: (t) =>
              t.expeditionId.equals(expeditionId) &
              t.userProfileId.equals(profile.id!),
          transaction: transaction,
        );
        if (member != null) {
          member.score += challenge.xpReward;
          await ExpeditionMember.db.updateRow(
            session,
            member,
            transaction: transaction,
          );
        }
      }

      if (awardedXp > 0 && progress != null) {
        final newTotal = progress.totalXp + awardedXp;
        final newLevel = computeLevelFromXp(newTotal);
        progress
          ..totalXp = newTotal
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

      return inserted;
    });

    // Update answeredProfileIds in ExpeditionState and reveal if all online answered.
    Map<String, dynamic> stageMap = {};
    try {
      if (state.stageDataJson != null) {
        stageMap = Map<String, dynamic>.from(
          jsonDecode(state.stageDataJson!) as Map,
        );
      }
    } catch (_) {}
    final answered =
        (stageMap['answeredProfileIds'] as List?)
            ?.map((e) => (e as num).toInt())
            .toSet() ??
        <int>{};
    answered.add(profile.id!);
    stageMap['answeredProfileIds'] = answered.toList();

    final onlineIds =
        _onlineMembers[expeditionId]?.keys.toSet() ?? {profile.id!};
    if (onlineIds.every(answered.contains)) {
      stageMap['revealed'] = true;
      stageMap['correctAnswer'] = challenge.expectedAnswer;
      if (challenge.explanation != null) {
        stageMap['explanation'] = challenge.explanation;
      }
      if (challenge.sourceAttribution != null) {
        stageMap['sourceAttribution'] = challenge.sourceAttribution;
      }
    }
    state
      ..stageDataJson = jsonEncode(stageMap)
      ..updatedAt = now;
    final savedState = await ExpeditionState.db.updateRow(session, state);

    final leaderboard = await loadExpeditionMembers(session, expeditionId);
    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.challengeCompleted,
        expeditionId: expeditionId,
        userProfileId: profile.id!,
        username: profile.username,
        challengeId: challengeId,
        xpAwarded: isCorrect ? challenge.xpReward : 0,
        leaderboard: leaderboard,
        gameState: savedState,
        timestamp: now,
      ),
    );
    return submission;
  }

  /// Submits an independent GeoGuessr coordinate guess for the current site.
  Future<ExpeditionGeoGuess> submitExpeditionGeoGuess(
    Session session, {
    required int expeditionId,
    required double latitude,
    required double longitude,
  }) async {
    validateCoordinates(latitude, longitude);
    final profile = await requireUserProfile(session);
    final isMember = await _isMember(
      session,
      expeditionId,
      profile.id!,
      activeOnly: true,
    );
    if (!isMember) {
      throw StateError('You are not an active member of this expedition.');
    }

    final state = await ExpeditionState.db.findFirstRow(
      session,
      where: (t) => t.expeditionId.equals(expeditionId),
    );
    if (state == null ||
        state.stage != ExpeditionStage.geoguessr ||
        state.currentHeritageSiteId == null) {
      throw StateError('GeoGuessr round is not currently active.');
    }

    final siteId = state.currentHeritageSiteId!;
    final site = await HeritageSite.db.findById(session, siteId);
    if (site == null) {
      throw StateError('Target heritage site not found.');
    }

    final distanceKm =
        haversineDistanceMeters(
          latitude,
          longitude,
          site.latitude,
          site.longitude,
        ) /
        1000.0;
    final isCorrect = distanceKm <= geoGuessCorrectThresholdKm;
    final points = isCorrect
        ? (3000.0 * exp(-distanceKm / 5.0)).round().clamp(0, 3000)
        : 0;
    final xpBonus = isCorrect ? (points / 30.0).round() : 0;
    final now = DateTime.now().toUtc();

    final guess = await session.db.transaction((transaction) async {
      final existing = await ExpeditionGeoGuess.db.findFirstRow(
        session,
        where: (t) =>
            t.expeditionId.equals(expeditionId) &
            t.heritageSiteId.equals(siteId) &
            t.userProfileId.equals(profile.id!),
        transaction: transaction,
      );
      if (existing != null) {
        throw StateError('You have already submitted your GeoGuessr pin.');
      }

      final inserted = await ExpeditionGeoGuess.db.insertRow(
        session,
        ExpeditionGeoGuess(
          expeditionId: expeditionId,
          heritageSiteId: siteId,
          userProfileId: profile.id!,
          username: profile.username,
          guessedLatitude: latitude,
          guessedLongitude: longitude,
          distanceKm: distanceKm,
          isCorrect: isCorrect,
          pointsAwarded: points,
          submittedAt: now,
        ),
        transaction: transaction,
      );

      final member = await ExpeditionMember.db.findFirstRow(
        session,
        where: (t) =>
            t.expeditionId.equals(expeditionId) &
            t.userProfileId.equals(profile.id!),
        transaction: transaction,
      );
      if (member != null) {
        member.score += points;
        await ExpeditionMember.db.updateRow(
          session,
          member,
          transaction: transaction,
        );
      }

      if (xpBonus > 0) {
        final progress = await PlayerProgress.db.findFirstRow(
          session,
          where: (t) => t.userProfileId.equals(profile.id!),
          transaction: transaction,
          lockMode: LockMode.forUpdate,
        );
        if (progress != null) {
          final newTotal = progress.totalXp + xpBonus;
          final newLevel = computeLevelFromXp(newTotal);
          progress
            ..totalXp = newTotal
            ..level = newLevel
            ..rankTitle = computeRankTitle(newLevel)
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
      }

      return inserted;
    });

    // Track submission in stageDataJson without exposing site coordinates.
    Map<String, dynamic> stageMap = {};
    try {
      if (state.stageDataJson != null) {
        stageMap = Map<String, dynamic>.from(
          jsonDecode(state.stageDataJson!) as Map,
        );
      }
    } catch (_) {}
    final submitted =
        (stageMap['submittedProfileIds'] as List?)
            ?.map((e) => (e as num).toInt())
            .toSet() ??
        <int>{};
    submitted.add(profile.id!);
    stageMap['submittedProfileIds'] = submitted.toList();
    state
      ..stageDataJson = jsonEncode(stageMap)
      ..updatedAt = now;
    final savedState = await ExpeditionState.db.updateRow(session, state);

    final leaderboard = await loadExpeditionMembers(session, expeditionId);
    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.geoGuessSubmitted,
        expeditionId: expeditionId,
        userProfileId: profile.id!,
        username: profile.username,
        xpAwarded: points,
        leaderboard: leaderboard,
        gameState: savedState,
        message: '${profile.username} locked their GeoGuessr pin!',
        timestamp: now,
      ),
    );
    return guess;
  }

  /// Returns GeoGuessr results for a site once revealed or after caller submitted.
  Future<List<ExpeditionGeoGuess>> getExpeditionGeoResults(
    Session session, {
    required int expeditionId,
    required int heritageSiteId,
  }) async {
    final profile = await requireUserProfile(session);
    final isMember = await _isMember(session, expeditionId, profile.id!);
    if (!isMember) {
      throw StateError('Unauthorized.');
    }
    final state = await ExpeditionState.db.findFirstRow(
      session,
      where: (t) => t.expeditionId.equals(expeditionId),
    );
    final revealed =
        state != null &&
        (state.stage == ExpeditionStage.siteResults ||
            state.stage == ExpeditionStage.nextSite ||
            state.stage == ExpeditionStage.completed);
    if (!revealed) {
      return ExpeditionGeoGuess.db.find(
        session,
        where: (t) =>
            t.expeditionId.equals(expeditionId) &
            t.heritageSiteId.equals(heritageSiteId) &
            t.userProfileId.equals(profile.id!),
      );
    }
    return ExpeditionGeoGuess.db.find(
      session,
      where: (t) =>
          t.expeditionId.equals(expeditionId) &
          t.heritageSiteId.equals(heritageSiteId),
      orderBy: (t) => t.pointsAwarded.desc(),
    );
  }

  ExpeditionStage _nextStageFor(ExpeditionStage current) => switch (current) {
    ExpeditionStage.lobby => ExpeditionStage.heritageIntro,
    ExpeditionStage.heritageIntro => ExpeditionStage.heritageVideo,
    ExpeditionStage.heritageVideo => ExpeditionStage.historicalDiscovery,
    ExpeditionStage.historicalDiscovery => ExpeditionStage.teamQuiz,
    ExpeditionStage.teamQuiz => ExpeditionStage.geoguessr,
    ExpeditionStage.geoguessr => ExpeditionStage.siteResults,
    ExpeditionStage.siteResults => ExpeditionStage.nextSite,
    ExpeditionStage.nextSite => ExpeditionStage.heritageIntro,
    ExpeditionStage.completed => ExpeditionStage.completed,
  };

  Future<List<Challenge>> _loadSiteQuizChallenges(
    Session session,
    int siteId,
  ) async {
    var targetSiteId = siteId;
    var all = await Challenge.db.find(
      session,
      where: (t) =>
          t.heritageSiteId.equals(targetSiteId) &
          t.isActive.equals(true) &
          (t.type.equals(ChallengeType.quiz) |
              t.type.equals(ChallengeType.riddle)),
      orderBy: (t) => t.orderIndex,
    );

    if (all.isEmpty) {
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
          all = await Challenge.db.find(
            session,
            where: (t) =>
                t.heritageSiteId.equals(parent!.id!) &
                t.isActive.equals(true) &
                (t.type.equals(ChallengeType.quiz) |
                    t.type.equals(ChallengeType.riddle)),
            orderBy: (t) => t.orderIndex,
          );
        }
      }
    }

    if (all.length <= 4) return all;
    final shared = all.where((c) => c.mode != 'expedition_only').toList();
    final expOnly = all.where((c) => c.mode == 'expedition_only').toList();
    final selected = <Challenge>[
      ...shared.take(2),
      ...expOnly.take(2),
    ];
    for (final c in all) {
      if (selected.length >= 4) break;
      if (!selected.any((s) => s.id == c.id)) {
        selected.add(c);
      }
    }
    return selected;
  }

  Future<String> _buildGeoGuessStageData(
    Session session,
    int siteId,
    DateTime now,
  ) async {
    final site = await HeritageSite.db.findById(session, siteId);
    String? imageUrl;
    var isPanoramic = false;
    var source = 'None';
    String? attribution;

    if (site != null) {
      try {
        final street = await const MapillaryService().findNearestImagery(
          session,
          latitude: site.latitude,
          longitude: site.longitude,
        );
        if (street != null) {
          imageUrl = street.imageUrl;
          isPanoramic = street.isPanoramic;
          source = 'Mapillary';
          attribution = street.attribution;
        }
      } catch (e) {
        session.log(
          'Expedition GeoGuessr Mapillary lookup failed for siteId=${site.id} (${e.runtimeType}).',
          level: LogLevel.warning,
        );
      }

      if (imageUrl == null) {
        try {
          final gallery = await const WikimediaCommonsService()
              .findMonumentGallery(
                session,
                siteName: site.name,
                city: site.city,
                limit: 1,
              );
          if (gallery.isNotEmpty) {
            final commons = gallery.first;
            imageUrl = commons.thumbnailUrl;
            isPanoramic = false;
            source = 'Wikimedia Commons';
            attribution = commons.attributionText;
          }
        } catch (e) {
          session.log(
            'Expedition GeoGuessr Wikimedia lookup failed for siteId=${site.id} (${e.runtimeType}).',
            level: LogLevel.warning,
          );
        }
      }
    }

    return jsonEncode({
      'imageUrl': imageUrl,
      'isPanoramic': isPanoramic,
      'imagerySource': source,
      'attribution': attribution,
      'roundExpiresAt': now.add(const Duration(seconds: 60)).toIso8601String(),
      'submittedProfileIds': <int>[],
    });
  }

  /// Allows the host to complete an expedition and credit member counts.
  Future<Expedition> endExpedition(
    Session session,
    int expeditionId,
  ) async {
    final profile = await requireUserProfile(session);
    final expedition = await _requireHostExpedition(
      session,
      expeditionId,
      profile.id!,
    );
    if (expedition.status == ExpeditionStatus.completed ||
        expedition.status == ExpeditionStatus.cancelled) {
      throw StateError('Expedition has already ended.');
    }

    final now = DateTime.now().toUtc();
    final updated = await session.db.transaction((transaction) async {
      expedition
        ..status = ExpeditionStatus.completed
        ..endedAt = now
        ..updatedAt = now;
      final saved = await Expedition.db.updateRow(
        session,
        expedition,
        transaction: transaction,
      );

      final activeMembers = await ExpeditionMember.db.find(
        session,
        where: (t) =>
            t.expeditionId.equals(expeditionId) & t.isActive.equals(true),
        transaction: transaction,
      );
      for (final member in activeMembers) {
        final progress = await PlayerProgress.db.findFirstRow(
          session,
          where: (t) => t.userProfileId.equals(member.userProfileId),
          transaction: transaction,
        );
        if (progress != null) {
          progress
            ..expeditionsCompletedCount = progress.expeditionsCompletedCount + 1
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
      }
      return saved;
    });

    _clearExpeditionPings(expeditionId);
    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.statusChanged,
        expeditionId: expeditionId,
        status: updated.status,
        userProfileId: profile.id!,
        username: profile.username,
        timestamp: now,
      ),
    );
    return updated;
  }

  /// Leaves an expedition, safely transferring host role or cancelling if empty.
  Future<Expedition> leaveExpedition(
    Session session,
    int expeditionId,
  ) async {
    final profile = await requireUserProfile(session);
    final expedition = await Expedition.db.findById(session, expeditionId);
    if (expedition == null) {
      throw StateError('Expedition not found.');
    }

    final member = await ExpeditionMember.db.findFirstRow(
      session,
      where: (t) =>
          t.expeditionId.equals(expeditionId) &
          t.userProfileId.equals(profile.id!) &
          t.isActive.equals(true),
    );
    if (member == null) {
      throw StateError('You are not an active member of this expedition.');
    }

    final now = DateTime.now().toUtc();
    ExpeditionStatus? newStatus;

    final updatedExpedition = await session.db.transaction((transaction) async {
      member
        ..isActive = false
        ..leftAt = now
        ..role = ExpeditionMemberRole.member;
      await ExpeditionMember.db.updateRow(
        session,
        member,
        transaction: transaction,
      );

      final remaining = await ExpeditionMember.db.find(
        session,
        where: (t) =>
            t.expeditionId.equals(expeditionId) & t.isActive.equals(true),
        orderBy: (t) => t.joinedAt,
        transaction: transaction,
      );

      if (remaining.isEmpty) {
        if (expedition.status != ExpeditionStatus.completed) {
          expedition
            ..status = ExpeditionStatus.cancelled
            ..endedAt = now
            ..updatedAt = now;
          newStatus = expedition.status;
          return Expedition.db.updateRow(
            session,
            expedition,
            transaction: transaction,
          );
        }
        return expedition;
      }

      if (expedition.hostId == profile.id!) {
        final nextHost = remaining.first;
        nextHost.role = ExpeditionMemberRole.host;
        await ExpeditionMember.db.updateRow(
          session,
          nextHost,
          transaction: transaction,
        );

        expedition
          ..hostId = nextHost.userProfileId
          ..updatedAt = now;
        return Expedition.db.updateRow(
          session,
          expedition,
          transaction: transaction,
        );
      }

      return expedition;
    });

    final members = await loadExpeditionMembers(session, expeditionId);
    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.memberLeft,
        expeditionId: expeditionId,
        userProfileId: profile.id!,
        username: profile.username,
        status: newStatus,
        leaderboard: members,
        timestamp: now,
      ),
    );
    if (newStatus != null) {
      _clearExpeditionPings(expeditionId);
      _onlineMembers.remove(expeditionId);
      await publishExpeditionEvent(
        session,
        ExpeditionEvent(
          type: ExpeditionEventType.statusChanged,
          expeditionId: expeditionId,
          status: newStatus,
          timestamp: now,
        ),
      );
    }

    return updatedExpedition;
  }

  /// Broadcasts player presence updates to authorized expedition members.
  Future<void> updatePresence(
    Session session, {
    required int expeditionId,
    required bool isPresent,
  }) async {
    final profile = await requireUserProfile(session);
    final isMember = await _isMember(
      session,
      expeditionId,
      profile.id!,
      activeOnly: true,
    );
    if (!isMember) {
      throw StateError('You are not an active member of this expedition.');
    }
    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.presenceChanged,
        expeditionId: expeditionId,
        userProfileId: profile.id!,
        username: profile.username,
        isPresent: isPresent,
        timestamp: DateTime.now().toUtc(),
      ),
    );
  }

  /// Broadcasts an ephemeral live GPS update to active expedition members.
  /// Locations are never persisted to PostgreSQL for player privacy.
  Future<void> updateLocation(
    Session session, {
    required int expeditionId,
    required double latitude,
    required double longitude,
    double? accuracyMeters,
  }) async {
    validateCoordinates(latitude, longitude);
    if (accuracyMeters != null &&
        (accuracyMeters.isNaN ||
            accuracyMeters < 0 ||
            accuracyMeters > 200.0)) {
      throw ArgumentError(
        'Location accuracy must be between 0 and 200 meters.',
      );
    }

    final profile = await requireUserProfile(session);
    final expedition = await Expedition.db.findById(session, expeditionId);
    if (expedition == null) {
      throw StateError('Expedition not found.');
    }
    if (expedition.status != ExpeditionStatus.active) {
      throw StateError(
        'Live location sharing is only allowed while an expedition is active.',
      );
    }
    final isMember = await _isMember(
      session,
      expeditionId,
      profile.id!,
      activeOnly: true,
    );
    if (!isMember) {
      throw StateError('You are not an active member of this expedition.');
    }

    final now = DateTime.now().toUtc();
    _pruneStalePings(now);
    final pingKey = '$expeditionId:${profile.id!}';
    final previous = _lastPings[pingKey];
    if (previous != null) {
      final elapsed = now.difference(previous.at);
      final moved = haversineDistanceMeters(
        previous.lat,
        previous.lon,
        latitude,
        longitude,
      );
      if (elapsed < _minLocationInterval && moved < _minMoveMeters) {
        return;
      }
    }
    _lastPings[pingKey] = (at: now, lat: latitude, lon: longitude);

    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.locationUpdated,
        expeditionId: expeditionId,
        userProfileId: profile.id!,
        username: profile.username,
        latitude: latitude,
        longitude: longitude,
        timestamp: now,
      ),
    );
  }

  /// Streams real-time expedition events to authorized active members only.
  Stream<ExpeditionEvent> watchExpedition(
    Session session,
    int expeditionId,
  ) async* {
    final profile = await requireUserProfile(session);
    final expedition = await Expedition.db.findById(session, expeditionId);
    if (expedition == null || expedition.status == ExpeditionStatus.cancelled) {
      throw StateError('Expedition is unavailable.');
    }
    final isMember = await _isMember(
      session,
      expeditionId,
      profile.id!,
      activeOnly: true,
    );
    if (!isMember) {
      throw StateError(
        'You are not authorized to subscribe to this expedition.',
      );
    }

    final channel = expeditionChannelName(expeditionId);
    final stream = session.messages.createStream<ExpeditionEvent>(channel);
    final now = DateTime.now().toUtc();

    final roomPresence = _onlineMembers.putIfAbsent(expeditionId, () => {});
    roomPresence[profile.id!] = profile.username;

    // Emit current online members to this subscriber immediately so late
    // joiners and reconnecting clients see accurate online presence.
    for (final entry in roomPresence.entries.toList()) {
      yield ExpeditionEvent(
        type: ExpeditionEventType.presenceChanged,
        expeditionId: expeditionId,
        userProfileId: entry.key,
        username: entry.value,
        isPresent: true,
        timestamp: now,
      );
    }

    await publishExpeditionEvent(
      session,
      ExpeditionEvent(
        type: ExpeditionEventType.presenceChanged,
        expeditionId: expeditionId,
        userProfileId: profile.id!,
        username: profile.username,
        isPresent: true,
        timestamp: now,
      ),
    );

    try {
      await for (final event in stream) {
        yield event;
        if (event.type == ExpeditionEventType.statusChanged &&
            (event.status == ExpeditionStatus.completed ||
                event.status == ExpeditionStatus.cancelled)) {
          break;
        }
      }
    } finally {
      final online = _onlineMembers[expeditionId];
      online?.remove(profile.id!);
      if (online != null && online.isEmpty) {
        _onlineMembers.remove(expeditionId);
      }
      try {
        await publishExpeditionEvent(
          session,
          ExpeditionEvent(
            type: ExpeditionEventType.presenceChanged,
            expeditionId: expeditionId,
            userProfileId: profile.id!,
            username: profile.username,
            isPresent: false,
            timestamp: DateTime.now().toUtc(),
          ),
        );
      } catch (_) {
        // Ignore disconnect broadcast errors when session is already closed.
      }
    }
  }

  void _clearExpeditionPings(int expeditionId) {
    final prefix = '$expeditionId:';
    _lastPings.removeWhere((k, _) => k.startsWith(prefix));
  }

  void _pruneStalePings(DateTime now) {
    if (_lastPings.length < 256) return;
    _lastPings.removeWhere(
      (_, v) => now.difference(v.at) > const Duration(hours: 1),
    );
  }

  Future<bool> _isMember(
    Session session,
    int expeditionId,
    int userProfileId, {
    bool activeOnly = false,
  }) async {
    final member = await ExpeditionMember.db.findFirstRow(
      session,
      where: (t) => activeOnly
          ? t.expeditionId.equals(expeditionId) &
                t.userProfileId.equals(userProfileId) &
                t.isActive.equals(true)
          : t.expeditionId.equals(expeditionId) &
                t.userProfileId.equals(userProfileId),
    );
    return member != null;
  }

  Future<Expedition> _requireHostExpedition(
    Session session,
    int expeditionId,
    int userProfileId,
  ) async {
    final expedition = await Expedition.db.findById(session, expeditionId);
    if (expedition == null) {
      throw StateError('Expedition not found.');
    }
    if (expedition.hostId != userProfileId) {
      throw StateError('Only the expedition host can perform this action.');
    }
    return expedition;
  }

  Future<String> _generateUniqueRoomCode(Session session) async {
    for (var attempt = 0; attempt < 10; attempt++) {
      final code = List.generate(
        6,
        (_) => _roomCodeChars[_random.nextInt(_roomCodeChars.length)],
      ).join();
      final existing = await Expedition.db.findFirstRow(
        session,
        where: (t) => t.roomCode.equals(code),
      );
      if (existing == null) return code;
    }
    throw StateError('Unable to generate a unique room code. Please retry.');
  }
}
