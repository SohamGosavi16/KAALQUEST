import 'package:aneshannnn_client/aneshannnn_client.dart';

import '../client.dart';

/// Thin service wrapper over the generated Serverpod client.
/// Never returns mocked or fabricated backend data.
class AnveshanService {
  const AnveshanService();

  static const Duration _reqTimeout = Duration(seconds: 15);
  static const Duration _streetViewTimeout = Duration(seconds: 25);

  // --- Player ---
  Future<UserProfile> ensureMyProfile() =>
      client.player.ensureMyProfile().timeout(_reqTimeout);

  Future<UserProfile?> getMyProfile() =>
      client.player.getMyProfile().timeout(_reqTimeout);

  Future<UserProfile> updateProfile({
    String? displayName,
    String? bio,
    String? preferredLanguage,
  }) => client.player.updateProfile(
    displayName: displayName,
    bio: bio,
    preferredLanguage: preferredLanguage,
  );

  Future<PlayerStats> getMyStats() =>
      client.player.getMyStats().timeout(_reqTimeout);

  Future<PlayerProgress> selectTitle(String title) =>
      client.player.selectTitle(title);

  Future<List<LeaderboardEntry>> getLeaderboard({
    String scope = 'global',
    int limit = 25,
  }) => client.player.getLeaderboard(scope: scope, limit: limit);

  Future<List<ExpeditionHistoryEntry>> getExpeditionHistory({int limit = 20}) =>
      client.player.getExpeditionHistory(limit: limit).timeout(_reqTimeout);

  Future<PlayerProgress> getMyProgress() => client.player.getMyProgress();

  // --- Heritage Discovery ---
  Future<List<HeritageSite>> listActiveSites({int limit = 200}) =>
      client.heritage.listActiveSites(limit: limit).timeout(_reqTimeout);

  Future<GlobalHeritageResult> queryGlobalSites({
    double? minLat,
    double? maxLat,
    double? minLon,
    double? maxLon,
    double zoom = 1.5,
    String? query,
    String? unescoCategory,
    String? appCategory,
    String? country,
    String? district,
    bool includeComponents = false,
    int limit = 80,
    int offset = 0,
  }) => client.heritage
      .queryGlobalSites(
        minLat: minLat,
        maxLat: maxLat,
        minLon: minLon,
        maxLon: maxLon,
        zoom: zoom,
        query: query,
        unescoCategory: unescoCategory,
        appCategory: appCategory,
        country: country,
        district: district,
        includeComponents: includeComponents,
        limit: limit,
        offset: offset,
      )
      .timeout(_reqTimeout);

  Future<List<String>> listCountries() =>
      client.heritage.listCountries().timeout(_reqTimeout);

  Future<List<NearbyHeritageSite>> findNearbySites({
    required double latitude,
    required double longitude,
    double radiusMeters = 5000.0,
    int limit = 20,
  }) => client.heritage
      .findNearby(
        latitude: latitude,
        longitude: longitude,
        radiusMeters: radiusMeters,
        limit: limit,
      )
      .timeout(_reqTimeout);

  Future<HeritageSite?> getSiteDetails(int siteId) =>
      client.heritage.getSiteDetails(siteId);

  Future<HeritageDetailBundle> getHeritageDetailBundle(
    int siteId, {
    bool forceRefresh = false,
  }) => client.heritage.getHeritageDetailBundle(
    siteId,
    forceRefresh: forceRefresh,
  );

  Future<List<HeritageImage>> getHeritageGallery(int siteId, {int limit = 8}) =>
      client.heritage.getHeritageGallery(siteId, limit: limit);

  Future<List<StreetImageryItem>> getStreetImagery(
    int siteId, {
    double radiusMeters = 300.0,
    int limit = 10,
  }) => client.heritage.getStreetImagery(
    siteId,
    radiusMeters: radiusMeters,
    limit: limit,
  );

  Future<HeritageEnrichment?> refreshHeritageMetadata(int siteId) =>
      client.heritage.refreshHeritageMetadata(siteId);

  Future<List<HistoricalFact>> getVerifiedFacts(int siteId) =>
      client.heritage.getVerifiedFacts(siteId, limit: 50, offset: 0);

  Future<List<HistoricalFact>> getHistoricalFeed({
    required double latitude,
    required double longitude,
    double radiusMeters = 5000.0,
    int limit = 20,
  }) => client.heritage.getHistoricalFeed(
    latitude: latitude,
    longitude: longitude,
    radiusMeters: radiusMeters,
    limit: limit,
  );

  // --- Challenges ---
  Future<List<Challenge>> getChallengesForSite(int siteId) =>
      client.challenge.getChallengesForSite(siteId);

  Future<List<Challenge>> getChallengesForSiteFiltered(
    int siteId, {
    int? difficulty,
    bool? completedOnly,
    bool? includeExpeditionOnly,
  }) => client.challenge.getChallengesForSite(
    siteId,
    difficulty: difficulty,
    completedOnly: completedOnly,
    includeExpeditionOnly: includeExpeditionOnly,
  );

  Future<GlobalHeritageResult> getSitesForChallenges({
    String? country,
    String? category,
    String? searchQuery,
    int limit = 50,
    int offset = 0,
  }) => client.challenge.getSitesForChallenges(
    country: country,
    category: category,
    searchQuery: searchQuery,
    limit: limit,
    offset: offset,
  );

  Future<ContentCoverageReport> getContentCoverageReport() =>
      client.challenge.getContentCoverageReport();

  Future<List<int>> getCompletedChallengeIds({int? siteId}) =>
      client.challenge.getCompletedChallengeIds(siteId: siteId);

  Future<Challenge?> getChallengeDetails(int challengeId) =>
      client.challenge.getChallengeDetails(challengeId);

  Future<ChallengeSubmission> submitAnswer({
    required int challengeId,
    required String answerText,
    int? expeditionId,
  }) => client.challenge.submitAnswer(
    challengeId: challengeId,
    answerText: answerText,
    expeditionId: expeditionId,
  );

  Future<ChallengeSubmission> submitPhoto({
    required int challengeId,
    required String photoStoragePath,
    double? latitude,
    double? longitude,
    int? expeditionId,
  }) => client.challenge.submitPhoto(
    challengeId: challengeId,
    photoStoragePath: photoStoragePath,
    latitude: latitude,
    longitude: longitude,
    expeditionId: expeditionId,
  );

  Future<ChallengeSubmission> submitGps({
    required int challengeId,
    required double latitude,
    required double longitude,
    int? expeditionId,
  }) => client.challenge.submitGps(
    challengeId: challengeId,
    latitude: latitude,
    longitude: longitude,
    expeditionId: expeditionId,
  );

  // --- Expeditions ---
  Future<ExpeditionDetails> createExpedition({
    required int heritageSiteId,
    required String title,
    int maxMembers = 6,
    bool isPublic = false,
  }) => client.expedition.createExpedition(
    heritageSiteId: heritageSiteId,
    title: title,
    maxMembers: maxMembers,
    isPublic: isPublic,
  );

  Future<ExpeditionDetails> joinExpedition(String roomCode) =>
      client.expedition.joinExpedition(roomCode);

  Future<ExpeditionDetails> getExpeditionDetails(int expeditionId) =>
      client.expedition.getExpeditionDetails(expeditionId);

  Future<Expedition> startExpedition(int expeditionId) =>
      client.expedition.startExpedition(expeditionId);

  Future<Expedition> endExpedition(int expeditionId) =>
      client.expedition.endExpedition(expeditionId);

  Future<Expedition> leaveExpedition(int expeditionId) =>
      client.expedition.leaveExpedition(expeditionId);

  Stream<ExpeditionEvent> watchExpedition(int expeditionId) =>
      client.expedition.watchExpedition(expeditionId);

  Future<void> updatePresence({
    required int expeditionId,
    required bool isPresent,
  }) => client.expedition.updatePresence(
    expeditionId: expeditionId,
    isPresent: isPresent,
  );

  Future<void> updateLocation({
    required int expeditionId,
    required double latitude,
    required double longitude,
    double? accuracyMeters,
  }) => client.expedition.updateLocation(
    expeditionId: expeditionId,
    latitude: latitude,
    longitude: longitude,
    accuracyMeters: accuracyMeters,
  );

  Future<List<ExpeditionDestinationInfo>> suggestDestination({
    required int expeditionId,
    required int heritageSiteId,
  }) => client.expedition.suggestDestination(
    expeditionId: expeditionId,
    heritageSiteId: heritageSiteId,
  );

  Future<List<ExpeditionDestinationInfo>> toggleDestinationVote({
    required int expeditionId,
    required int heritageSiteId,
  }) => client.expedition.toggleDestinationVote(
    expeditionId: expeditionId,
    heritageSiteId: heritageSiteId,
  );

  Future<List<ExpeditionDestinationInfo>> confirmItinerary({
    required int expeditionId,
    required List<int> orderedSiteIds,
  }) => client.expedition.confirmItinerary(
    expeditionId: expeditionId,
    orderedSiteIds: orderedSiteIds,
  );

  Future<ExpeditionState> advanceExpeditionStage({
    required int expeditionId,
    ExpeditionStage? targetStage,
  }) => client.expedition.advanceStage(
    expeditionId: expeditionId,
    targetStage: targetStage,
  );

  Future<ChallengeSubmission> submitExpeditionQuizAnswer({
    required int expeditionId,
    required int challengeId,
    required String answerText,
  }) => client.expedition.submitExpeditionQuizAnswer(
    expeditionId: expeditionId,
    challengeId: challengeId,
    answerText: answerText,
  );

  Future<ExpeditionGeoGuess> submitExpeditionGeoGuess({
    required int expeditionId,
    required double latitude,
    required double longitude,
  }) => client.expedition.submitExpeditionGeoGuess(
    expeditionId: expeditionId,
    latitude: latitude,
    longitude: longitude,
  );

  Future<List<ExpeditionGeoGuess>> getExpeditionGeoResults({
    required int expeditionId,
    required int heritageSiteId,
  }) => client.expedition.getExpeditionGeoResults(
    expeditionId: expeditionId,
    heritageSiteId: heritageSiteId,
  );

  // --- Street View Guess Challenge ---
  Future<StreetViewRoundView> startStreetViewGame({
    int rounds = 5,
    int? expeditionId,
  }) => client.streetView
      .startGame(rounds: rounds, expeditionId: expeditionId)
      .timeout(_streetViewTimeout);

  Future<StreetViewRoundView> getStreetViewRound(
    int gameId,
    int roundNumber,
  ) => client.streetView
      .getRound(gameId, roundNumber)
      .timeout(_streetViewTimeout);

  Future<StreetViewRoundReveal> submitStreetViewGuess({
    required int roundId,
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
  }) => client.streetView
      .submitGuess(
        roundId: roundId,
        guessedSiteId: guessedSiteId,
        guessedLatitude: guessedLatitude,
        guessedLongitude: guessedLongitude,
      )
      .timeout(_streetViewTimeout);

  Future<List<StreetViewGameResult>> getStreetViewHistory({int limit = 20}) =>
      client.streetView.getMyHistory(limit: limit).timeout(_streetViewTimeout);

  Future<List<StreetViewGameResult>> getStreetViewLeaderboard({
    int limit = 20,
  }) => client.streetView
      .getLeaderboard(limit: limit)
      .timeout(_streetViewTimeout);
}
