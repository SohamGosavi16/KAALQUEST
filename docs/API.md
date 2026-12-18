# KAALQUEST Backend API Reference

All endpoints are implemented in `aneshannnn_server/lib/src/endpoints/` and exposed via typed RPC and streaming methods in `aneshannnn_client`.

---

## 1. Authentication (`EmailIdpEndpoint` / Serverpod Auth)
- Configured in `aneshannnn_server/lib/server.dart` using `EmailIdpConfigFromPasswords`.
- Password hashing: native Argon2id (`serverpod_argon2`).
- Session tokens: JWT access + refresh tokens (`jwtHmacSha512PrivateKey`, `jwtRefreshTokenHashPepper`).
- OTP verification: `sendRegistrationVerificationCode`, `sendPasswordResetVerificationCode`, `sendOtpLoginVerificationCode` via `GmailSmtpService`.

---

## 2. `PlayerEndpoint` (`client.player`, `requireLogin = true`)
- `initializeProfile({username, displayName, bio, avatarStoragePath, preferredLanguage})` → `UserProfile`
- `getMyProfile()` → `UserProfile?`
- `ensureMyProfile()` → `UserProfile` (concurrency-safe, idempotent profile + `PlayerProgress` initialization)
- `updateProfile({displayName, bio, avatarStoragePath, preferredLanguage})` → `UserProfile`
- `getMyProgress()` → `PlayerProgress`
- `getMyStats()` → `PlayerStats`
- `selectTitle(title)` → `PlayerProgress`
- `getLeaderboard({scope: 'global'|'weekly'|'party', limit})` → `List<LeaderboardEntry>`
- `getExpeditionHistory({limit})` → `List<ExpeditionHistoryEntry>`

---

## 3. `HeritageEndpoint` (`client.heritage`)
- `findNearby({latitude, longitude, radiusMeters, limit})` → `List<NearbyHeritageSite>`
- `listActiveSites({limit})` → `List<HeritageSite>`
- `queryGlobalSites({minLat, maxLat, minLon, maxLon, zoom, query, unescoCategory, appCategory, country, district, includeComponents, limit, offset})` → `GlobalHeritageResult`
- `listCountries()` → `List<String>`
- `getSiteDetails(siteId)` → `HeritageSite?`
- `getVerifiedFacts(siteId, {limit, offset})` → `List<HistoricalFact>`
- `getHistoricalFeed({latitude, longitude, radiusMeters, limit})` → `List<HistoricalFact>`
- `getHeritageDetailBundle(siteId, {forceRefresh})` → `HeritageDetailBundle`
- `getHeritageGallery(siteId, {limit})` → `List<HeritageImage>`
- `getStreetImagery(siteId, {radiusMeters, limit})` → `List<StreetImageryItem>`
- `refreshHeritageMetadata(siteId)` → `HeritageEnrichment?`

---

## 4. `ChallengeEndpoint` (`client.challenge`, `requireLogin = true`)
- `getChallengesForSite(siteId, {difficulty, completedOnly, includeExpeditionOnly})` → `List<Challenge>` (sanitized: strips `expectedAnswer` and `explanation`)
- `getSitesForChallenges({country, category, searchQuery, limit, offset})` → `GlobalHeritageResult`
- `getContentCoverageReport()` → `ContentCoverageReport`
- `getChallengeDetails(challengeId)` → `Challenge?` (sanitized)
- `getCompletedChallengeIds({siteId})` → `List<int>`
- `submitAnswer({challengeId, answerText, expeditionId})` → `ChallengeSubmission` (returns `explanation`, `sourceAttribution`, `correctAnswer`, and idempotent `xpAwarded`)
- `submitPhoto({challengeId, photoStoragePath, latitude, longitude, expeditionId})` → `ChallengeSubmission`
- `submitGps({challengeId, latitude, longitude, expeditionId})` → `ChallengeSubmission`

---

## 5. `ExpeditionEndpoint` (`client.expedition`, `requireLogin = true`)
- `createExpedition({heritageSiteId, title, maxMembers, isPublic})` → `ExpeditionDetails`
- `joinExpedition(roomCode)` / `leaveExpedition(expeditionId)`
- `startExpedition(expeditionId)` / `endExpedition(expeditionId)`
- `suggestDestination({expeditionId, heritageSiteId})` / `toggleDestinationVote({expeditionId, heritageSiteId})` / `confirmItinerary({expeditionId, orderedSiteIds})`
- `advanceStage({expeditionId, targetStage})` → `ExpeditionState`
- `submitExpeditionQuizAnswer({expeditionId, challengeId, answerText})` → `ChallengeSubmission`
- `submitExpeditionGeoGuess({expeditionId, latitude, longitude})` → `ExpeditionGeoGuess`
- `getExpeditionGeoResults(expeditionId, {siteId})` → `List<ExpeditionGeoGuess>`
- `updateLocation({expeditionId, latitude, longitude, accuracyMeters, recordedAt})` → `ExpeditionMemberInfo`
- `watchExpedition(expeditionId)` → `Stream<ExpeditionEvent>`
- `getExpeditionDetails(expeditionId)` → `ExpeditionDetails`
- `listMyExpeditions()` → `List<Expedition>`

---

## 6. `StreetViewEndpoint` (`client.streetView`, `requireLogin = true`)
- `startGame({rounds, expeditionId})` → `StreetViewRoundView` (country-diverse global pool, no target coordinates)
- `getRound(gameId, roundNumber)` → `StreetViewRoundView`
- `submitGuess({roundId, guessedSiteId, guessedLatitude, guessedLongitude})` → `StreetViewRoundReveal` (1 km Haversine threshold)
- `getMyHistory({limit})` / `getLeaderboard({limit})` → `List<StreetViewGameResult>`
