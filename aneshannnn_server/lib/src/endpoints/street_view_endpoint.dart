import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/mapillary_service.dart';
import '../services/mystery_location_seeder.dart';
import '../utils/auth_utils.dart';
import '../utils/geo_utils.dart';
import '../utils/xp_utils.dart';

/// Server-authoritative Street View Guess Challenge endpoint.
class StreetViewEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const int defaultRounds = 5;
  static const int roundDurationSeconds = 60;
  static const int maxMonumentScore = 2000;
  static const int maxLocationScore = 3000;
  static final _random = Random.secure();

  /// Computes location score: `3000 * exp(-distanceKm / 5)`, clamped `0..3000`.
  static int computeLocationScore(double distanceMeters) {
    final distanceKm = distanceMeters / 1000.0;
    final raw = (maxLocationScore * exp(-distanceKm / 5.0)).round();
    return raw.clamp(0, maxLocationScore);
  }

  /// Starts a new 5-round Street View Guess game and returns round 1 (sanitized).
  Future<StreetViewRoundView> startGame(
    Session session, {
    int rounds = defaultRounds,
    int? expeditionId,
  }) async {
    final profile = await requireUserProfile(session);

    // Avoid repeating locations from the player's last 3 games when possible.
    final recentGames = await StreetViewGame.db.find(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
      orderBy: (t) => t.startedAt.desc(),
      limit: 3,
    );
    final recentLocIds = <int>{};
    if (recentGames.isNotEmpty) {
      final recentGameIds = recentGames
          .map((g) => g.id)
          .whereType<int>()
          .toSet();
      if (recentGameIds.isNotEmpty) {
        final recentRounds = await StreetViewRound.db.find(
          session,
          where: (t) => t.gameId.inSet(recentGameIds),
        );
        recentLocIds.addAll(recentRounds.map((r) => r.mysteryLocationId));
      }
    }

    // Fetch a bounded random sample of active mystery locations instead of
    // loading all 6,900+ rows into memory. Prioritize entries with existing
    // imagery so round 1 starts without slow external API calls.
    final safeRequestedRounds = rounds.clamp(1, 20);
    final candidateLimit = (safeRequestedRounds * 12 + recentLocIds.length)
        .clamp(60, 120);
    final candidateRows = await session.db.unsafeQuery(
      'SELECT "id" FROM "mystery_locations" '
      'WHERE "isActive" = true '
      'ORDER BY ("imageUrl" IS NOT NULL AND length(trim("imageUrl")) > 0) DESC, random() '
      'LIMIT @limit',
      parameters: QueryParameters.named({'limit': candidateLimit}),
    );
    final candidateIds = candidateRows
        .map((r) => r.first)
        .whereType<int>()
        .toSet();
    if (candidateIds.length < 4) {
      throw StateError(
        'At least 4 active mystery locations are required to start a game.',
      );
    }

    final activeLocations = await MysteryLocation.db.find(
      session,
      where: (t) => t.id.inSet(candidateIds),
    );
    if (activeLocations.length < 4) {
      throw StateError(
        'At least 4 active mystery locations are required to start a game.',
      );
    }

    final candidateSiteIds = activeLocations
        .map((l) => l.heritageSiteId)
        .toSet();
    final allSites = await HeritageSite.db.find(
      session,
      where: (t) => t.id.inSet(candidateSiteIds) & t.isActive.equals(true),
    );
    final siteById = {
      for (final s in allSites)
        if (s.id != null &&
            s.latitude.isFinite &&
            s.longitude.isFinite &&
            s.latitude >= -90 &&
            s.latitude <= 90 &&
            s.longitude >= -180 &&
            s.longitude <= 180)
          s.id!: s,
    };

    final validLocations = activeLocations.where((l) {
      final site = siteById[l.heritageSiteId];
      if (site == null) return false;
      return l.latitude.isFinite &&
          l.longitude.isFinite &&
          l.latitude >= -90 &&
          l.latitude <= 90 &&
          l.longitude >= -180 &&
          l.longitude <= 180;
    }).toList();

    final roundCount = safeRequestedRounds.clamp(1, validLocations.length);

    final eligibleGlobal = validLocations.where((l) {
      final hasLocImg = l.imageUrl != null && l.imageUrl!.trim().isNotEmpty;
      final site = siteById[l.heritageSiteId];
      final hasSiteImg =
          site?.externalImageUrl != null &&
          site!.externalImageUrl!.trim().isNotEmpty;
      return hasLocImg || hasSiteImg;
    }).toList();

    final basePool = eligibleGlobal.length >= roundCount
        ? eligibleGlobal
        : validLocations;
    final freshPool = basePool
        .where((l) => l.id != null && !recentLocIds.contains(l.id))
        .toList();
    final pool = (freshPool.length >= roundCount ? freshPool : [...basePool])
      ..shuffle(_random);

    // Select with country diversity so rounds span multiple countries globally.
    final chosenLocations = <MysteryLocation>[];
    final seenCountries = <String>{};
    final chosenIds = <int>{};
    for (final loc in pool) {
      if (chosenLocations.length >= roundCount) break;
      final country = (siteById[loc.heritageSiteId]?.country ?? '')
          .trim()
          .toLowerCase();
      if (country.isNotEmpty && seenCountries.contains(country)) continue;
      if (country.isNotEmpty) seenCountries.add(country);
      if (loc.id != null) chosenIds.add(loc.id!);
      chosenLocations.add(loc);
    }
    for (final loc in pool) {
      if (chosenLocations.length >= roundCount) break;
      if (loc.id != null && chosenIds.contains(loc.id!)) continue;
      if (loc.id != null) chosenIds.add(loc.id!);
      chosenLocations.add(loc);
    }

    final now = DateTime.now().toUtc();
    await Future.wait(
      List.generate(chosenLocations.length, (i) async {
        chosenLocations[i] = await _ensureFreshImagery(
          session,
          chosenLocations[i],
          site: siteById[chosenLocations[i].heritageSiteId],
          now: now,
        );
      }),
    );

    final firstRound = await session.db.transaction((transaction) async {
      final game = await StreetViewGame.db.insertRow(
        session,
        StreetViewGame(
          userProfileId: profile.id!,
          expeditionId: expeditionId,
          status: StreetViewGameStatus.active,
          totalRounds: roundCount,
          currentRoundIndex: 1,
          totalScore: 0,
          xpAwarded: 0,
          startedAt: now,
        ),
        transaction: transaction,
      );

      StreetViewRound? initial;
      for (var i = 0; i < chosenLocations.length; i++) {
        final target = chosenLocations[i];
        final targetSite = siteById[target.heritageSiteId];
        final distractors =
            allSites
                .where((s) => s.id != null && s.id != target.heritageSiteId)
                .toList()
              ..shuffle(_random);
        final options = <HeritageSite>[
          ?targetSite,
          ...distractors.take(3),
        ]..shuffle(_random);

        final roundStarted = i == 0 ? now : now;
        final inserted = await StreetViewRound.db.insertRow(
          session,
          StreetViewRound(
            gameId: game.id!,
            roundNumber: i + 1,
            mysteryLocationId: target.id!,
            optionSiteIdsJson: jsonEncode(options.map((o) => o.id!).toList()),
            optionNamesJson: jsonEncode(options.map((o) => o.name).toList()),
            startedAt: roundStarted,
            expiresAt: roundStarted.add(
              const Duration(seconds: roundDurationSeconds),
            ),
            isLocked: false,
          ),
          transaction: transaction,
        );
        initial ??= inserted;
      }
      return initial!;
    });

    return _toSanitizedView(
      firstRound,
      chosenLocations.first,
      totalRounds: roundCount,
    );
  }

  /// Fetches the current sanitized round for an active game owned by the caller.
  Future<StreetViewRoundView> getRound(
    Session session,
    int gameId,
    int roundNumber,
  ) async {
    final profile = await requireUserProfile(session);
    final game = await _requireOwnedGame(session, gameId, profile.id!);
    final round = await StreetViewRound.db.findFirstRow(
      session,
      where: (t) => t.gameId.equals(gameId) & t.roundNumber.equals(roundNumber),
    );
    if (round == null) {
      throw StateError('Round $roundNumber not found.');
    }

    // Refresh timer window when advancing to a newly opened round.
    if (!round.isLocked && round.roundNumber == game.currentRoundIndex) {
      final now = DateTime.now().toUtc();
      if (round.roundNumber > 1 &&
          round.startedAt.isAtSameMomentAs(game.startedAt)) {
        round
          ..startedAt = now
          ..expiresAt = now.add(const Duration(seconds: roundDurationSeconds));
        await StreetViewRound.db.updateRow(session, round);
      }
    }

    var location = await MysteryLocation.db.findById(
      session,
      round.mysteryLocationId,
    );
    if (location == null) {
      throw StateError('Mystery location missing.');
    }
    final site = await HeritageSite.db.findById(
      session,
      location.heritageSiteId,
    );
    location = await _ensureFreshImagery(
      session,
      location,
      site: site,
      now: DateTime.now().toUtc(),
    );
    session.log(
      'StreetView round served: game=${game.id} round=${round.roundNumber} source=${location.imagerySource ?? 'none'} isPano=${location.isPanoramic} host=${MapillaryService.safeUrlHost(location.imageUrl)}',
      level: LogLevel.info,
    );
    return _toSanitizedView(round, location, totalRounds: game.totalRounds);
  }

  /// Submits monument + map guess, validates server-side, locks round, and
  /// reveals the actual answer and score breakdown.
  Future<StreetViewRoundReveal> submitGuess(
    Session session, {
    required int roundId,
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
  }) async {
    if ((guessedLatitude != null && guessedLongitude == null) ||
        (guessedLatitude == null && guessedLongitude != null)) {
      throw ArgumentError(
        'Both guessedLatitude and guessedLongitude must be provided together.',
      );
    }
    if (guessedLatitude != null && guessedLongitude != null) {
      validateCoordinates(guessedLatitude, guessedLongitude);
    }

    final profile = await requireUserProfile(session);
    final now = DateTime.now().toUtc();

    return session.db.transaction((transaction) async {
      final round = await StreetViewRound.db.findById(
        session,
        roundId,
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (round == null) {
        throw StateError('Round not found.');
      }

      final game = await StreetViewGame.db.findById(
        session,
        round.gameId,
        transaction: transaction,
        lockMode: LockMode.forUpdate,
      );
      if (game == null || game.userProfileId != profile.id!) {
        throw StateError('You are not authorized to submit to this round.');
      }
      if (game.status != StreetViewGameStatus.active) {
        throw StateError('This game is already ${game.status.name}.');
      }

      final existingGuess = await StreetViewGuess.db.findFirstRow(
        session,
        where: (t) =>
            t.roundId.equals(roundId) & t.userProfileId.equals(profile.id!),
        transaction: transaction,
      );
      if (existingGuess != null || round.isLocked) {
        throw StateError('Duplicate submission: this round is already locked.');
      }

      final location = await MysteryLocation.db.findById(
        session,
        round.mysteryLocationId,
        transaction: transaction,
      );
      if (location == null) {
        throw StateError('Mystery location not found.');
      }

      final isTimedOut = now.isAfter(
        round.expiresAt.add(const Duration(seconds: 2)),
      );
      final isCorrectMonument =
          !isTimedOut && guessedSiteId == location.heritageSiteId;
      final monumentScore = isCorrectMonument ? maxMonumentScore : 0;

      double? distanceMeters;
      var locationScore = 0;
      if (!isTimedOut && guessedLatitude != null && guessedLongitude != null) {
        distanceMeters = haversineDistanceMeters(
          guessedLatitude,
          guessedLongitude,
          location.latitude,
          location.longitude,
        );
        locationScore = computeLocationScore(distanceMeters);
      }

      final totalRoundScore = monumentScore + locationScore;

      await StreetViewGuess.db.insertRow(
        session,
        StreetViewGuess(
          roundId: roundId,
          userProfileId: profile.id!,
          guessedSiteId: guessedSiteId,
          guessedLatitude: guessedLatitude,
          guessedLongitude: guessedLongitude,
          distanceMeters: distanceMeters,
          monumentScore: monumentScore,
          locationScore: locationScore,
          totalScore: totalRoundScore,
          isCorrectMonument: isCorrectMonument,
          isTimedOut: isTimedOut,
          submittedAt: now,
        ),
        transaction: transaction,
      );

      round.isLocked = true;
      await StreetViewRound.db.updateRow(
        session,
        round,
        transaction: transaction,
      );

      game.totalScore += totalRoundScore;
      final isFinalRound = round.roundNumber >= game.totalRounds;
      StreetViewGameResult? finalResult;

      if (isFinalRound) {
        game
          ..status = StreetViewGameStatus.completed
          ..completedAt = now;

        // Award XP once for completed game (1 XP per 100 points, min 10 XP).
        final xpEarned = (game.totalScore ~/ 100).clamp(10, 250);
        game.xpAwarded = xpEarned;

        final allRounds = await StreetViewRound.db.find(
          session,
          where: (t) => t.gameId.equals(game.id!),
          transaction: transaction,
        );
        final roundIds = allRounds.map((r) => r.id!).toSet();
        final guesses = await StreetViewGuess.db.find(
          session,
          where: (t) =>
              t.roundId.inSet(roundIds) & t.userProfileId.equals(profile.id!),
          transaction: transaction,
        );

        final correctCount = guesses.where((g) => g.isCorrectMonument).length;
        final distances = guesses
            .map((g) => g.distanceMeters)
            .whereType<double>()
            .toList();
        final avgDistance = distances.isEmpty
            ? 0.0
            : distances.reduce((a, b) => a + b) / distances.length;

        finalResult = await StreetViewGameResult.db.insertRow(
          session,
          StreetViewGameResult(
            gameId: game.id!,
            userProfileId: profile.id!,
            totalScore: game.totalScore,
            correctMonumentsCount: correctCount,
            averageDistanceMeters: avgDistance,
            xpAwarded: xpEarned,
            completedAt: now,
          ),
          transaction: transaction,
        );

        final progress = await PlayerProgress.db.findFirstRow(
          session,
          where: (t) => t.userProfileId.equals(profile.id!),
          transaction: transaction,
          lockMode: LockMode.forUpdate,
        );
        if (progress != null) {
          final newXp = progress.totalXp + xpEarned;
          final newLevel = computeLevelFromXp(newXp);
          progress
            ..totalXp = newXp
            ..level = newLevel
            ..rankTitle = computeRankTitle(newLevel)
            ..lastActivityAt = now
            ..updatedAt = now;
          await PlayerProgress.db.updateRow(
            session,
            progress,
            transaction: transaction,
          );
        }
      } else {
        game.currentRoundIndex = round.roundNumber + 1;
      }

      await StreetViewGame.db.updateRow(
        session,
        game,
        transaction: transaction,
      );

      return StreetViewRoundReveal(
        roundId: round.id!,
        gameId: game.id!,
        roundNumber: round.roundNumber,
        correctSiteId: location.heritageSiteId,
        correctSiteName: location.title,
        actualLatitude: location.latitude,
        actualLongitude: location.longitude,
        guessedSiteId: guessedSiteId,
        guessedLatitude: guessedLatitude,
        guessedLongitude: guessedLongitude,
        distanceMeters: distanceMeters,
        monumentScore: monumentScore,
        locationScore: locationScore,
        totalScore: totalRoundScore,
        isCorrectMonument: isCorrectMonument,
        isTimedOut: isTimedOut,
        gameCompleted: isFinalRound,
        finalResult: finalResult,
      );
    });
  }

  /// Returns the caller's completed Street View game history (most recent first).
  Future<List<StreetViewGameResult>> getMyHistory(
    Session session, {
    int limit = 20,
  }) async {
    final profile = await requireUserProfile(session);
    return StreetViewGameResult.db.find(
      session,
      where: (t) => t.userProfileId.equals(profile.id!),
      orderBy: (t) => t.completedAt.desc(),
      limit: limit.clamp(1, 50),
    );
  }

  /// Returns top Street View game scores for the leaderboard.
  Future<List<StreetViewGameResult>> getLeaderboard(
    Session session, {
    int limit = 20,
  }) async {
    return StreetViewGameResult.db.find(
      session,
      orderBy: (t) => t.totalScore.desc(),
      limit: limit.clamp(1, 50),
    );
  }

  Future<StreetViewGame> _requireOwnedGame(
    Session session,
    int gameId,
    int userProfileId,
  ) async {
    final game = await StreetViewGame.db.findById(session, gameId);
    if (game == null || game.userProfileId != userProfileId) {
      throw StateError('Game not found or access denied.');
    }
    return game;
  }

  Future<MysteryLocation> _ensureFreshImagery(
    Session session,
    MysteryLocation loc, {
    required HeritageSite? site,
    required DateTime now,
  }) async {
    final trimmedUrl = loc.imageUrl?.trim();
    final isMissing = trimmedUrl == null || trimmedUrl.isEmpty;
    final isMapillary = loc.imagerySource == 'mapillary';
    final isExpiredMapillary =
        isMapillary && MapillaryService.isUrlExpired(trimmedUrl, now: now);
    final isStaleMapillary =
        isMapillary && now.difference(loc.updatedAt).inHours >= 12;

    if (!isMissing && !isExpiredMapillary && !isStaleMapillary) {
      return loc;
    }

    var refreshed = loc;
    final previousUrl = trimmedUrl;
    try {
      refreshed = await MysteryLocationSeeder.refreshLocationImagery(
        session,
        loc,
        cityHint: site?.city,
      ).timeout(const Duration(seconds: 10));
    } catch (e) {
      session.log(
        'StreetView imagery refresh failed for locationId=${loc.id} (${e.runtimeType}).',
        level: LogLevel.warning,
      );
    }

    final refreshedUrl = refreshed.imageUrl?.trim();
    final stillExpiredMapillary =
        isExpiredMapillary &&
        refreshed.imagerySource == 'mapillary' &&
        (refreshedUrl == previousUrl ||
            MapillaryService.isUrlExpired(refreshedUrl, now: now));

    if (refreshedUrl == null || refreshedUrl.isEmpty || stillExpiredMapillary) {
      final extUrl = site?.externalImageUrl?.trim();
      if (extUrl != null && extUrl.isNotEmpty) {
        refreshed
          ..imageUrl = extUrl
          ..imagerySource = 'unesco'
          ..attribution = site?.attribution ?? 'UNESCO World Heritage Centre'
          ..isPanoramic = false
          ..updatedAt = now;
        refreshed = await MysteryLocation.db.updateRow(session, refreshed);
      } else if (stillExpiredMapillary) {
        refreshed
          ..imageUrl = null
          ..updatedAt = now;
        refreshed = await MysteryLocation.db.updateRow(session, refreshed);
      }
    }
    return refreshed;
  }

  StreetViewRoundView _toSanitizedView(
    StreetViewRound round,
    MysteryLocation location, {
    required int totalRounds,
  }) {
    final ids = (jsonDecode(round.optionSiteIdsJson) as List).cast<int>();
    final names = (jsonDecode(round.optionNamesJson) as List).cast<String>();
    final options = [
      for (var i = 0; i < ids.length && i < names.length; i++)
        MonumentOption(siteId: ids[i], name: names[i]),
    ];

    return StreetViewRoundView(
      roundId: round.id!,
      gameId: round.gameId,
      roundNumber: round.roundNumber,
      totalRounds: totalRounds,
      panoramaId: location.panoramaId,
      imagerySource: location.imagerySource,
      imageUrl: location.imageUrl,
      attribution: location.attribution,
      isPanoramic: location.isPanoramic,
      imageryDate: location.imageryDate,
      isStreetViewVerified: location.isStreetViewVerified,
      options: options,
      startedAt: round.startedAt,
      expiresAt: round.expiresAt,
      isLocked: round.isLocked,
    );
  }
}
