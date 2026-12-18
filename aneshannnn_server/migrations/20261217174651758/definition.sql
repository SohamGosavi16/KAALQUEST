BEGIN;

--
-- Function: gen_random_uuid_v7()
-- Source: https://gist.github.com/kjmph/5bd772b2c2df145aa645b837da7eca74
-- License: MIT (copyright notice included on the generator source code).
--
create or replace function gen_random_uuid_v7()
returns uuid
as $$
begin
  -- use random v4 uuid as starting point (which has the same variant we need)
  -- then overlay timestamp
  -- then set version 7 by flipping the 2 and 1 bit in the version 4 string
  return encode(
    set_bit(
      set_bit(
        overlay(uuid_send(gen_random_uuid())
                placing substring(int8send(floor(extract(epoch from clock_timestamp()) * 1000)::bigint) from 3)
                from 1 for 6
        ),
        52, 1
      ),
      53, 1
    ),
    'hex')::uuid;
end
$$
language plpgsql
volatile;

--
-- Class ChallengeSubmission as table challenge_submissions
--
CREATE TABLE "challenge_submissions" (
    "id" bigserial PRIMARY KEY,
    "challengeId" bigint NOT NULL,
    "userProfileId" bigint NOT NULL,
    "expeditionId" bigint,
    "answerText" text,
    "photoStoragePath" text,
    "submittedLatitude" double precision,
    "submittedLongitude" double precision,
    "verificationStatus" text NOT NULL DEFAULT 'pending'::text,
    "verificationNotes" text,
    "explanation" text,
    "sourceAttribution" text,
    "correctAnswer" text,
    "xpAwarded" bigint NOT NULL DEFAULT 0,
    "submittedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "verifiedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "submission_challenge_user_idx" ON "challenge_submissions" USING btree ("challengeId", "userProfileId");
CREATE INDEX "submission_expedition_idx" ON "challenge_submissions" USING btree ("expeditionId");
CREATE INDEX "submission_status_idx" ON "challenge_submissions" USING btree ("verificationStatus");

--
-- Class Challenge as table challenges
--
CREATE TABLE "challenges" (
    "id" bigserial PRIMARY KEY,
    "heritageSiteId" bigint NOT NULL,
    "title" text NOT NULL,
    "prompt" text NOT NULL,
    "type" text NOT NULL,
    "difficulty" bigint NOT NULL DEFAULT 1,
    "xpReward" bigint NOT NULL DEFAULT 50,
    "hint" text,
    "expectedAnswer" text,
    "optionsJson" text,
    "targetLatitude" double precision,
    "targetLongitude" double precision,
    "targetRadiusMeters" double precision,
    "referenceImageStoragePath" text,
    "referenceImageUrl" text,
    "explanation" text,
    "sourceAttribution" text,
    "mode" text,
    "challengeSubtype" text,
    "isActive" boolean NOT NULL DEFAULT true,
    "orderIndex" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "challenge_site_type_idx" ON "challenges" USING btree ("heritageSiteId", "type");
CREATE INDEX "challenge_site_order_idx" ON "challenges" USING btree ("heritageSiteId", "orderIndex");

--
-- Class ExpeditionDestination as table expedition_destinations
--
CREATE TABLE "expedition_destinations" (
    "id" bigserial PRIMARY KEY,
    "expeditionId" bigint NOT NULL,
    "heritageSiteId" bigint NOT NULL,
    "suggestedByProfileId" bigint NOT NULL,
    "isSelected" boolean NOT NULL DEFAULT false,
    "orderIndex" bigint NOT NULL DEFAULT 0,
    "voterIdsJson" text NOT NULL DEFAULT '[]'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "expedition_dest_unique_idx" ON "expedition_destinations" USING btree ("expeditionId", "heritageSiteId");
CREATE INDEX "expedition_dest_order_idx" ON "expedition_destinations" USING btree ("expeditionId", "isSelected", "orderIndex");

--
-- Class ExpeditionGeoGuess as table expedition_geo_guesses
--
CREATE TABLE "expedition_geo_guesses" (
    "id" bigserial PRIMARY KEY,
    "expeditionId" bigint NOT NULL,
    "heritageSiteId" bigint NOT NULL,
    "userProfileId" bigint NOT NULL,
    "username" text NOT NULL,
    "guessedLatitude" double precision NOT NULL,
    "guessedLongitude" double precision NOT NULL,
    "distanceKm" double precision NOT NULL,
    "isCorrect" boolean NOT NULL DEFAULT false,
    "pointsAwarded" bigint NOT NULL,
    "submittedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "expedition_geo_guess_unique_idx" ON "expedition_geo_guesses" USING btree ("expeditionId", "heritageSiteId", "userProfileId");

--
-- Class ExpeditionMember as table expedition_members
--
CREATE TABLE "expedition_members" (
    "id" bigserial PRIMARY KEY,
    "expeditionId" bigint NOT NULL,
    "userProfileId" bigint NOT NULL,
    "role" text NOT NULL DEFAULT 'member'::text,
    "isActive" boolean NOT NULL DEFAULT true,
    "score" bigint NOT NULL DEFAULT 0,
    "joinedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "leftAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "expedition_member_unique_idx" ON "expedition_members" USING btree ("expeditionId", "userProfileId");
CREATE INDEX "expedition_member_user_idx" ON "expedition_members" USING btree ("userProfileId");

--
-- Class ExpeditionState as table expedition_states
--
CREATE TABLE "expedition_states" (
    "id" bigserial PRIMARY KEY,
    "expeditionId" bigint NOT NULL,
    "stage" text NOT NULL DEFAULT 'lobby'::text,
    "currentDestinationIndex" bigint NOT NULL DEFAULT 0,
    "currentHeritageSiteId" bigint,
    "currentChallengeId" bigint,
    "currentChallengeIndex" bigint NOT NULL DEFAULT 0,
    "stageStartedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "stageDataJson" text,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "expedition_state_exp_idx" ON "expedition_states" USING btree ("expeditionId");

--
-- Class Expedition as table expeditions
--
CREATE TABLE "expeditions" (
    "id" bigserial PRIMARY KEY,
    "roomCode" text NOT NULL,
    "title" text NOT NULL,
    "heritageSiteId" bigint NOT NULL,
    "hostId" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'lobby'::text,
    "maxMembers" bigint NOT NULL DEFAULT 6,
    "isPublic" boolean NOT NULL DEFAULT false,
    "startedAt" timestamp without time zone,
    "endedAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "expedition_room_code_idx" ON "expeditions" USING btree ("roomCode");
CREATE INDEX "expedition_site_status_idx" ON "expeditions" USING btree ("heritageSiteId", "status");
CREATE INDEX "expedition_host_idx" ON "expeditions" USING btree ("hostId");

--
-- Class HeritageEnrichment as table heritage_enrichments
--
CREATE TABLE "heritage_enrichments" (
    "id" bigserial PRIMARY KEY,
    "heritageSiteId" bigint NOT NULL,
    "wikipediaTitle" text,
    "wikipediaUrl" text,
    "summary" text,
    "wikidataId" text,
    "constructionPeriod" text,
    "historicalEra" text,
    "architectOrBuilder" text,
    "unescoDesignation" text,
    "fetchedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "heritage_enrichment_site_idx" ON "heritage_enrichments" USING btree ("heritageSiteId");

--
-- Class HeritageSite as table heritage_sites
--
CREATE TABLE "heritage_sites" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "slug" text NOT NULL,
    "description" text NOT NULL,
    "city" text NOT NULL,
    "district" text,
    "taluka" text,
    "state" text NOT NULL,
    "country" text NOT NULL DEFAULT 'India'::text,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "geofenceRadiusMeters" double precision NOT NULL DEFAULT 150.0,
    "era" text,
    "category" text NOT NULL,
    "protectionCategory" text,
    "isUnesco" boolean NOT NULL DEFAULT false,
    "unescoId" text,
    "parentUnescoId" text,
    "region" text,
    "unescoCategory" text,
    "yearInscribed" bigint,
    "unescoUrl" text,
    "componentsJson" text,
    "attribution" text,
    "isComponent" boolean NOT NULL DEFAULT false,
    "externalImageUrl" text,
    "sourceReference" text,
    "architecturalStyle" text,
    "historicalSignificance" text,
    "coverImageStoragePath" text,
    "isActive" boolean NOT NULL DEFAULT true,
    "isVerified" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "heritage_site_slug_idx" ON "heritage_sites" USING btree ("slug");
CREATE INDEX "heritage_site_city_idx" ON "heritage_sites" USING btree ("city");
CREATE INDEX "heritage_site_district_idx" ON "heritage_sites" USING btree ("district");
CREATE INDEX "heritage_site_country_idx" ON "heritage_sites" USING btree ("country");
CREATE INDEX "heritage_site_unesco_idx" ON "heritage_sites" USING btree ("unescoId");
CREATE INDEX "heritage_site_unesco_cat_idx" ON "heritage_sites" USING btree ("unescoCategory");
CREATE INDEX "heritage_site_geo_idx" ON "heritage_sites" USING btree ("latitude", "longitude");
CREATE INDEX "heritage_site_active_idx" ON "heritage_sites" USING btree ("isActive");

--
-- Class HistoricalFact as table historical_facts
--
CREATE TABLE "historical_facts" (
    "id" bigserial PRIMARY KEY,
    "heritageSiteId" bigint NOT NULL,
    "title" text NOT NULL,
    "content" text NOT NULL,
    "eraLabel" text,
    "sourceTitle" text NOT NULL,
    "sourceAuthor" text,
    "sourceUrl" text,
    "sourceCitation" text,
    "verificationStatus" text NOT NULL DEFAULT 'pending'::text,
    "verifiedByUserProfileId" bigint,
    "verifiedAt" timestamp without time zone,
    "isPublished" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "historical_fact_site_status_idx" ON "historical_facts" USING btree ("heritageSiteId", "verificationStatus");
CREATE INDEX "historical_fact_published_idx" ON "historical_facts" USING btree ("isPublished");

--
-- Class MysteryLocation as table mystery_locations
--
CREATE TABLE "mystery_locations" (
    "id" bigserial PRIMARY KEY,
    "heritageSiteId" bigint NOT NULL,
    "title" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "panoramaId" text,
    "imagerySource" text,
    "mapillaryImageId" text,
    "imageUrl" text,
    "attribution" text,
    "isPanoramic" boolean NOT NULL DEFAULT false,
    "imageryDate" text,
    "isStreetViewVerified" boolean NOT NULL DEFAULT false,
    "isActive" boolean NOT NULL DEFAULT true,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "mystery_location_site_idx" ON "mystery_locations" USING btree ("heritageSiteId");
CREATE INDEX "mystery_location_active_idx" ON "mystery_locations" USING btree ("isActive");

--
-- Class PlayerProgress as table player_progress
--
CREATE TABLE "player_progress" (
    "id" bigserial PRIMARY KEY,
    "userProfileId" bigint NOT NULL,
    "totalXp" bigint NOT NULL DEFAULT 0,
    "level" bigint NOT NULL DEFAULT 1,
    "rankTitle" text NOT NULL DEFAULT 'Novice Explorer'::text,
    "selectedTitle" text,
    "unlockedTitlesJson" text NOT NULL DEFAULT '["Novice Explorer"]'::text,
    "sitesDiscoveredCount" bigint NOT NULL DEFAULT 0,
    "challengesCompletedCount" bigint NOT NULL DEFAULT 0,
    "expeditionsCompletedCount" bigint NOT NULL DEFAULT 0,
    "achievementsJson" text NOT NULL DEFAULT '[]'::text,
    "siteTitlesJson" text NOT NULL DEFAULT '{}'::text,
    "lastActivityAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "player_progress_user_idx" ON "player_progress" USING btree ("userProfileId");
CREATE INDEX "player_progress_xp_idx" ON "player_progress" USING btree ("totalXp");

--
-- Class StreetViewGameResult as table street_view_game_results
--
CREATE TABLE "street_view_game_results" (
    "id" bigserial PRIMARY KEY,
    "gameId" bigint NOT NULL,
    "userProfileId" bigint NOT NULL,
    "totalScore" bigint NOT NULL,
    "correctMonumentsCount" bigint NOT NULL,
    "averageDistanceMeters" double precision NOT NULL,
    "xpAwarded" bigint NOT NULL,
    "completedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "sv_result_game_idx" ON "street_view_game_results" USING btree ("gameId");
CREATE INDEX "sv_result_score_idx" ON "street_view_game_results" USING btree ("totalScore");

--
-- Class StreetViewGame as table street_view_games
--
CREATE TABLE "street_view_games" (
    "id" bigserial PRIMARY KEY,
    "userProfileId" bigint NOT NULL,
    "expeditionId" bigint,
    "status" text NOT NULL DEFAULT 'active'::text,
    "totalRounds" bigint NOT NULL DEFAULT 5,
    "currentRoundIndex" bigint NOT NULL DEFAULT 1,
    "totalScore" bigint NOT NULL DEFAULT 0,
    "xpAwarded" bigint NOT NULL DEFAULT 0,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "completedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "sv_game_user_status_idx" ON "street_view_games" USING btree ("userProfileId", "status");
CREATE INDEX "sv_game_expedition_idx" ON "street_view_games" USING btree ("expeditionId");

--
-- Class StreetViewGuess as table street_view_guesses
--
CREATE TABLE "street_view_guesses" (
    "id" bigserial PRIMARY KEY,
    "roundId" bigint NOT NULL,
    "userProfileId" bigint NOT NULL,
    "guessedSiteId" bigint,
    "guessedLatitude" double precision,
    "guessedLongitude" double precision,
    "distanceMeters" double precision,
    "monumentScore" bigint NOT NULL DEFAULT 0,
    "locationScore" bigint NOT NULL DEFAULT 0,
    "totalScore" bigint NOT NULL DEFAULT 0,
    "isCorrectMonument" boolean NOT NULL DEFAULT false,
    "isTimedOut" boolean NOT NULL DEFAULT false,
    "submittedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "sv_guess_round_user_idx" ON "street_view_guesses" USING btree ("roundId", "userProfileId");

--
-- Class StreetViewRound as table street_view_rounds
--
CREATE TABLE "street_view_rounds" (
    "id" bigserial PRIMARY KEY,
    "gameId" bigint NOT NULL,
    "roundNumber" bigint NOT NULL,
    "mysteryLocationId" bigint NOT NULL,
    "optionSiteIdsJson" text NOT NULL,
    "optionNamesJson" text NOT NULL,
    "startedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone NOT NULL,
    "isLocked" boolean NOT NULL DEFAULT false
);

-- Indexes
CREATE UNIQUE INDEX "sv_round_game_num_idx" ON "street_view_rounds" USING btree ("gameId", "roundNumber");

--
-- Class UserProfile as table user_profiles
--
CREATE TABLE "user_profiles" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "username" text NOT NULL,
    "displayName" text NOT NULL,
    "avatarStoragePath" text,
    "bio" text,
    "preferredLanguage" text NOT NULL DEFAULT 'en'::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_profile_auth_user_id_idx" ON "user_profiles" USING btree ("authUserId");
CREATE UNIQUE INDEX "user_profile_username_idx" ON "user_profiles" USING btree ("username");

--
-- Class CloudStorageEntry as table serverpod_cloud_storage
--
CREATE TABLE "serverpod_cloud_storage" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "addedTime" timestamp without time zone NOT NULL,
    "expiration" timestamp without time zone,
    "byteData" bytea NOT NULL,
    "verified" boolean NOT NULL,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_path_idx" ON "serverpod_cloud_storage" USING btree ("storageId", "path");
CREATE INDEX "serverpod_cloud_storage_expiration" ON "serverpod_cloud_storage" USING btree ("expiration");

--
-- Class CloudStorageDirectDownloadEntry as table serverpod_cloud_storage_direct_download
--
CREATE TABLE "serverpod_cloud_storage_direct_download" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "downloadFileName" text,
    "contentType" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_download_auth_key" ON "serverpod_cloud_storage_direct_download" USING btree ("authKey");
CREATE INDEX "serverpod_cloud_storage_direct_download_expiration" ON "serverpod_cloud_storage_direct_download" USING btree ("expiration");

--
-- Class CloudStorageDirectUploadEntry as table serverpod_cloud_storage_direct_upload
--
CREATE TABLE "serverpod_cloud_storage_direct_upload" (
    "id" bigserial PRIMARY KEY,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "expiration" timestamp without time zone NOT NULL,
    "authKey" text NOT NULL,
    "maxFileSize" bigint NOT NULL DEFAULT 10485760,
    "contentLength" bigint,
    "preventOverwrite" boolean NOT NULL DEFAULT false,
    "contentType" text,
    "cacheControl" text,
    "contentDisposition" text,
    "contentEncoding" text,
    "customMetadata" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_cloud_storage_direct_upload_storage_path" ON "serverpod_cloud_storage_direct_upload" USING btree ("storageId", "path");

--
-- Class FutureCallEntry as table serverpod_future_call
--
CREATE TABLE "serverpod_future_call" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "serializedObject" text,
    "serverId" text NOT NULL,
    "identifier" text,
    "scheduling" json,
    "serializedRetryPolicy" text,
    "failedAttempts" bigint NOT NULL DEFAULT 0
);

-- Indexes
CREATE INDEX "serverpod_future_call_time_idx" ON "serverpod_future_call" USING btree ("time");
CREATE INDEX "serverpod_future_call_serverId_idx" ON "serverpod_future_call" USING btree ("serverId");
CREATE INDEX "serverpod_future_call_identifier_idx" ON "serverpod_future_call" USING btree ("identifier");

--
-- Class FutureCallClaimEntry as table serverpod_future_call_claim
--
CREATE TABLE "serverpod_future_call_claim" (
    "id" bigserial PRIMARY KEY,
    "futureCallId" bigint,
    "lastHeartbeatTime" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "future_call_unique_idx" ON "serverpod_future_call_claim" USING btree ("futureCallId");

--
-- Class ServerHealthConnectionInfo as table serverpod_health_connection_info
--
CREATE TABLE "serverpod_health_connection_info" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "active" bigint NOT NULL,
    "closing" bigint NOT NULL,
    "idle" bigint NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_connection_info_timestamp_idx" ON "serverpod_health_connection_info" USING btree ("timestamp", "serverId", "granularity");

--
-- Class ServerHealthMetric as table serverpod_health_metric
--
CREATE TABLE "serverpod_health_metric" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "serverId" text NOT NULL,
    "timestamp" timestamp without time zone NOT NULL,
    "isHealthy" boolean NOT NULL,
    "value" double precision NOT NULL,
    "granularity" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_health_metric_timestamp_idx" ON "serverpod_health_metric" USING btree ("timestamp", "serverId", "name", "granularity");

--
-- Class LogEntry as table serverpod_log
--
CREATE TABLE "serverpod_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "reference" text,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "logLevel" bigint NOT NULL,
    "message" text NOT NULL,
    "error" text,
    "stackTrace" text,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_log_sessionLogId_idx" ON "serverpod_log" USING btree ("sessionLogId", "order");

--
-- Class MessageLogEntry as table serverpod_message_log
--
CREATE TABLE "serverpod_message_log" (
    "id" bigserial PRIMARY KEY,
    "sessionLogId" bigint NOT NULL,
    "serverId" text NOT NULL,
    "messageId" bigint NOT NULL,
    "endpoint" text NOT NULL,
    "messageName" text NOT NULL,
    "duration" double precision NOT NULL,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_message_log_sessionLogId_idx" ON "serverpod_message_log" USING btree ("sessionLogId", "order");

--
-- Class MethodInfo as table serverpod_method
--
CREATE TABLE "serverpod_method" (
    "id" bigserial PRIMARY KEY,
    "endpoint" text NOT NULL,
    "method" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_method_endpoint_method_idx" ON "serverpod_method" USING btree ("endpoint", "method");

--
-- Class DatabaseMigrationVersion as table serverpod_migrations
--
CREATE TABLE "serverpod_migrations" (
    "id" bigserial PRIMARY KEY,
    "module" text NOT NULL,
    "version" text NOT NULL,
    "timestamp" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_migrations_ids" ON "serverpod_migrations" USING btree ("module");

--
-- Class QueryLogEntry as table serverpod_query_log
--
CREATE TABLE "serverpod_query_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "sessionLogId" bigint NOT NULL,
    "messageId" bigint,
    "query" text NOT NULL,
    "duration" double precision NOT NULL,
    "numRows" bigint,
    "error" text,
    "stackTrace" text,
    "slow" boolean NOT NULL,
    "order" bigint NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_query_log_sessionLogId_idx" ON "serverpod_query_log" USING btree ("sessionLogId", "order");

--
-- Class ReadWriteTestEntry as table serverpod_readwrite_test
--
CREATE TABLE "serverpod_readwrite_test" (
    "id" bigserial PRIMARY KEY,
    "number" bigint NOT NULL
);

--
-- Class RuntimeSettings as table serverpod_runtime_settings
--
CREATE TABLE "serverpod_runtime_settings" (
    "id" bigserial PRIMARY KEY,
    "logSettings" json NOT NULL,
    "logSettingsOverrides" json NOT NULL,
    "logServiceCalls" boolean NOT NULL,
    "logMalformedCalls" boolean NOT NULL
);

--
-- Class SessionLogEntry as table serverpod_session_log
--
CREATE TABLE "serverpod_session_log" (
    "id" bigserial PRIMARY KEY,
    "serverId" text NOT NULL,
    "time" timestamp without time zone NOT NULL,
    "module" text,
    "endpoint" text,
    "method" text,
    "duration" double precision,
    "numQueries" bigint,
    "slow" boolean,
    "error" text,
    "stackTrace" text,
    "authenticatedUserId" bigint,
    "userId" text,
    "isOpen" boolean,
    "touched" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "serverpod_session_log_serverid_idx" ON "serverpod_session_log" USING btree ("serverId");
CREATE INDEX "serverpod_session_log_time_idx" ON "serverpod_session_log" USING btree ("time");
CREATE INDEX "serverpod_session_log_touched_idx" ON "serverpod_session_log" USING btree ("touched");
CREATE INDEX "serverpod_session_log_isopen_idx" ON "serverpod_session_log" USING btree ("isOpen");

--
-- Class AnonymousAccount as table serverpod_auth_idp_anonymous_account
--
CREATE TABLE "serverpod_auth_idp_anonymous_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

--
-- Class AppleAccount as table serverpod_auth_idp_apple_account
--
CREATE TABLE "serverpod_auth_idp_apple_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userIdentifier" text NOT NULL,
    "refreshToken" text NOT NULL,
    "refreshTokenRequestedWithBundleIdentifier" boolean NOT NULL,
    "lastRefreshedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text,
    "isEmailVerified" boolean,
    "isPrivateEmail" boolean,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_apple_account_identifier" ON "serverpod_auth_idp_apple_account" USING btree ("userIdentifier");

--
-- Class EmailAccount as table serverpod_auth_idp_email_account
--
CREATE TABLE "serverpod_auth_idp_email_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "passwordHash" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_email" ON "serverpod_auth_idp_email_account" USING btree ("email");

--
-- Class EmailAccountOtpLoginRequest as table serverpod_auth_idp_email_account_otp_login_request
--
CREATE TABLE "serverpod_auth_idp_email_account_otp_login_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "completeChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_otp_login_request_email" ON "serverpod_auth_idp_email_account_otp_login_request" USING btree ("email");

--
-- Class EmailAccountPasswordResetRequest as table serverpod_auth_idp_email_account_password_reset_request
--
CREATE TABLE "serverpod_auth_idp_email_account_password_reset_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "emailAccountId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "challengeId" uuid NOT NULL,
    "setPasswordChallengeId" uuid
);

--
-- Class EmailAccountRequest as table serverpod_auth_idp_email_account_request
--
CREATE TABLE "serverpod_auth_idp_email_account_request" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "email" text NOT NULL,
    "challengeId" uuid NOT NULL,
    "createAccountChallengeId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_email_account_request_email" ON "serverpod_auth_idp_email_account_request" USING btree ("email");

--
-- Class FacebookAccount as table serverpod_auth_idp_facebook_account
--
CREATE TABLE "serverpod_auth_idp_facebook_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "fullName" text,
    "firstName" text,
    "lastName" text
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_facebook_account_user_identifier" ON "serverpod_auth_idp_facebook_account" USING btree ("userIdentifier");

--
-- Class FirebaseAccount as table serverpod_auth_idp_firebase_account
--
CREATE TABLE "serverpod_auth_idp_firebase_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text,
    "phone" text,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_firebase_account_user_identifier" ON "serverpod_auth_idp_firebase_account" USING btree ("userIdentifier");

--
-- Class GitHubAccount as table serverpod_auth_idp_github_account
--
CREATE TABLE "serverpod_auth_idp_github_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_github_account_user_identifier" ON "serverpod_auth_idp_github_account" USING btree ("userIdentifier");

--
-- Class GoogleAccount as table serverpod_auth_idp_google_account
--
CREATE TABLE "serverpod_auth_idp_google_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "created" timestamp without time zone NOT NULL,
    "email" text NOT NULL,
    "userIdentifier" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_google_account_user_identifier" ON "serverpod_auth_idp_google_account" USING btree ("userIdentifier");

--
-- Class MicrosoftAccount as table serverpod_auth_idp_microsoft_account
--
CREATE TABLE "serverpod_auth_idp_microsoft_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userIdentifier" text NOT NULL,
    "email" text,
    "created" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_microsoft_account_user_identifier" ON "serverpod_auth_idp_microsoft_account" USING btree ("userIdentifier");

--
-- Class PasskeyAccount as table serverpod_auth_idp_passkey_account
--
CREATE TABLE "serverpod_auth_idp_passkey_account" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "keyId" bytea NOT NULL,
    "keyIdBase64" text NOT NULL,
    "clientDataJSON" bytea NOT NULL,
    "attestationObject" bytea NOT NULL,
    "originalChallenge" bytea NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_idp_passkey_account_key_id_base64" ON "serverpod_auth_idp_passkey_account" USING btree ("keyIdBase64");

--
-- Class PasskeyChallenge as table serverpod_auth_idp_passkey_challenge
--
CREATE TABLE "serverpod_auth_idp_passkey_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "challenge" bytea NOT NULL
);

--
-- Class RateLimitedRequestAttempt as table serverpod_auth_idp_rate_limited_request_attempt
--
CREATE TABLE "serverpod_auth_idp_rate_limited_request_attempt" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "domain" text NOT NULL,
    "source" text NOT NULL,
    "key" text NOT NULL,
    "ipAddress" text,
    "attemptedAt" timestamp without time zone NOT NULL,
    "extraData" json
);

-- Indexes
CREATE INDEX "serverpod_auth_idp_rate_limited_request_attempt_composite" ON "serverpod_auth_idp_rate_limited_request_attempt" USING btree ("domain", "source", "key", "attemptedAt");

--
-- Class SecretChallenge as table serverpod_auth_idp_secret_challenge
--
CREATE TABLE "serverpod_auth_idp_secret_challenge" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "challengeCodeHash" text NOT NULL
);

--
-- Class RefreshToken as table serverpod_auth_core_jwt_refresh_token
--
CREATE TABLE "serverpod_auth_core_jwt_refresh_token" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "extraClaims" text,
    "method" text NOT NULL,
    "fixedSecret" bytea NOT NULL,
    "rotatingSecretHash" text NOT NULL,
    "lastUpdatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "serverpod_auth_core_jwt_refresh_token_last_updated_at" ON "serverpod_auth_core_jwt_refresh_token" USING btree ("lastUpdatedAt");

--
-- Class UserProfile as table serverpod_auth_core_profile
--
CREATE TABLE "serverpod_auth_core_profile" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "userName" text,
    "fullName" text,
    "email" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "imageId" uuid
);

-- Indexes
CREATE UNIQUE INDEX "serverpod_auth_profile_user_profile_email_auth_user_id" ON "serverpod_auth_core_profile" USING btree ("authUserId");

--
-- Class UserProfileImage as table serverpod_auth_core_profile_image
--
CREATE TABLE "serverpod_auth_core_profile_image" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "userProfileId" uuid NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "storageId" text NOT NULL,
    "path" text NOT NULL,
    "url" text NOT NULL
);

--
-- Class ServerSideSession as table serverpod_auth_core_session
--
CREATE TABLE "serverpod_auth_core_session" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "authUserId" uuid NOT NULL,
    "scopeNames" json NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastUsedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" timestamp without time zone,
    "expireAfterUnusedFor" bigint,
    "sessionKeyHash" bytea NOT NULL,
    "sessionKeySalt" bytea NOT NULL,
    "method" text NOT NULL
);

--
-- Class AuthUser as table serverpod_auth_core_user
--
CREATE TABLE "serverpod_auth_core_user" (
    "id" uuid PRIMARY KEY DEFAULT gen_random_uuid_v7(),
    "createdAt" timestamp without time zone NOT NULL,
    "scopeNames" json NOT NULL,
    "blocked" boolean NOT NULL
);

--
-- Foreign relations for "challenge_submissions" table
--
ALTER TABLE ONLY "challenge_submissions"
    ADD CONSTRAINT "challenge_submissions_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "challenges"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "challenge_submissions"
    ADD CONSTRAINT "challenge_submissions_fk_1"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profiles"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "challenge_submissions"
    ADD CONSTRAINT "challenge_submissions_fk_2"
    FOREIGN KEY("expeditionId")
    REFERENCES "expeditions"("id")
    ON DELETE SET NULL
    ON UPDATE NO ACTION;

--
-- Foreign relations for "challenges" table
--
ALTER TABLE ONLY "challenges"
    ADD CONSTRAINT "challenges_fk_0"
    FOREIGN KEY("heritageSiteId")
    REFERENCES "heritage_sites"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "expedition_destinations" table
--
ALTER TABLE ONLY "expedition_destinations"
    ADD CONSTRAINT "expedition_destinations_fk_0"
    FOREIGN KEY("expeditionId")
    REFERENCES "expeditions"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "expedition_destinations"
    ADD CONSTRAINT "expedition_destinations_fk_1"
    FOREIGN KEY("heritageSiteId")
    REFERENCES "heritage_sites"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "expedition_geo_guesses" table
--
ALTER TABLE ONLY "expedition_geo_guesses"
    ADD CONSTRAINT "expedition_geo_guesses_fk_0"
    FOREIGN KEY("expeditionId")
    REFERENCES "expeditions"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "expedition_members" table
--
ALTER TABLE ONLY "expedition_members"
    ADD CONSTRAINT "expedition_members_fk_0"
    FOREIGN KEY("expeditionId")
    REFERENCES "expeditions"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "expedition_members"
    ADD CONSTRAINT "expedition_members_fk_1"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profiles"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "expedition_states" table
--
ALTER TABLE ONLY "expedition_states"
    ADD CONSTRAINT "expedition_states_fk_0"
    FOREIGN KEY("expeditionId")
    REFERENCES "expeditions"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "expeditions" table
--
ALTER TABLE ONLY "expeditions"
    ADD CONSTRAINT "expeditions_fk_0"
    FOREIGN KEY("heritageSiteId")
    REFERENCES "heritage_sites"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "expeditions"
    ADD CONSTRAINT "expeditions_fk_1"
    FOREIGN KEY("hostId")
    REFERENCES "user_profiles"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- Foreign relations for "heritage_enrichments" table
--
ALTER TABLE ONLY "heritage_enrichments"
    ADD CONSTRAINT "heritage_enrichments_fk_0"
    FOREIGN KEY("heritageSiteId")
    REFERENCES "heritage_sites"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "historical_facts" table
--
ALTER TABLE ONLY "historical_facts"
    ADD CONSTRAINT "historical_facts_fk_0"
    FOREIGN KEY("heritageSiteId")
    REFERENCES "heritage_sites"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "mystery_locations" table
--
ALTER TABLE ONLY "mystery_locations"
    ADD CONSTRAINT "mystery_locations_fk_0"
    FOREIGN KEY("heritageSiteId")
    REFERENCES "heritage_sites"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "player_progress" table
--
ALTER TABLE ONLY "player_progress"
    ADD CONSTRAINT "player_progress_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profiles"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "street_view_game_results" table
--
ALTER TABLE ONLY "street_view_game_results"
    ADD CONSTRAINT "street_view_game_results_fk_0"
    FOREIGN KEY("gameId")
    REFERENCES "street_view_games"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "street_view_game_results"
    ADD CONSTRAINT "street_view_game_results_fk_1"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profiles"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "street_view_games" table
--
ALTER TABLE ONLY "street_view_games"
    ADD CONSTRAINT "street_view_games_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profiles"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "street_view_guesses" table
--
ALTER TABLE ONLY "street_view_guesses"
    ADD CONSTRAINT "street_view_guesses_fk_0"
    FOREIGN KEY("roundId")
    REFERENCES "street_view_rounds"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "street_view_guesses"
    ADD CONSTRAINT "street_view_guesses_fk_1"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profiles"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "street_view_rounds" table
--
ALTER TABLE ONLY "street_view_rounds"
    ADD CONSTRAINT "street_view_rounds_fk_0"
    FOREIGN KEY("gameId")
    REFERENCES "street_view_games"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "street_view_rounds"
    ADD CONSTRAINT "street_view_rounds_fk_1"
    FOREIGN KEY("mysteryLocationId")
    REFERENCES "mystery_locations"("id")
    ON DELETE RESTRICT
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_future_call_claim" table
--
ALTER TABLE ONLY "serverpod_future_call_claim"
    ADD CONSTRAINT "serverpod_future_call_claim_fk_0"
    FOREIGN KEY("futureCallId")
    REFERENCES "serverpod_future_call"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_log" table
--
ALTER TABLE ONLY "serverpod_log"
    ADD CONSTRAINT "serverpod_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_message_log" table
--
ALTER TABLE ONLY "serverpod_message_log"
    ADD CONSTRAINT "serverpod_message_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_query_log" table
--
ALTER TABLE ONLY "serverpod_query_log"
    ADD CONSTRAINT "serverpod_query_log_fk_0"
    FOREIGN KEY("sessionLogId")
    REFERENCES "serverpod_session_log"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_anonymous_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_anonymous_account"
    ADD CONSTRAINT "serverpod_auth_idp_anonymous_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_apple_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_apple_account"
    ADD CONSTRAINT "serverpod_auth_idp_apple_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_otp_login_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_otp_login_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_otp_login_request_fk_1"
    FOREIGN KEY("completeChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_password_reset_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_0"
    FOREIGN KEY("emailAccountId")
    REFERENCES "serverpod_auth_idp_email_account"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_1"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_password_reset_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_password_reset_request_fk_2"
    FOREIGN KEY("setPasswordChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_email_account_request" table
--
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_0"
    FOREIGN KEY("challengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_idp_email_account_request"
    ADD CONSTRAINT "serverpod_auth_idp_email_account_request_fk_1"
    FOREIGN KEY("createAccountChallengeId")
    REFERENCES "serverpod_auth_idp_secret_challenge"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_facebook_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_facebook_account"
    ADD CONSTRAINT "serverpod_auth_idp_facebook_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_firebase_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_firebase_account"
    ADD CONSTRAINT "serverpod_auth_idp_firebase_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_github_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_github_account"
    ADD CONSTRAINT "serverpod_auth_idp_github_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_google_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_google_account"
    ADD CONSTRAINT "serverpod_auth_idp_google_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_microsoft_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_microsoft_account"
    ADD CONSTRAINT "serverpod_auth_idp_microsoft_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_idp_passkey_account" table
--
ALTER TABLE ONLY "serverpod_auth_idp_passkey_account"
    ADD CONSTRAINT "serverpod_auth_idp_passkey_account_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_jwt_refresh_token" table
--
ALTER TABLE ONLY "serverpod_auth_core_jwt_refresh_token"
    ADD CONSTRAINT "serverpod_auth_core_jwt_refresh_token_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_profile" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "serverpod_auth_core_profile"
    ADD CONSTRAINT "serverpod_auth_core_profile_fk_1"
    FOREIGN KEY("imageId")
    REFERENCES "serverpod_auth_core_profile_image"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION
    DEFERRABLE INITIALLY DEFERRED;

--
-- Foreign relations for "serverpod_auth_core_profile_image" table
--
ALTER TABLE ONLY "serverpod_auth_core_profile_image"
    ADD CONSTRAINT "serverpod_auth_core_profile_image_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "serverpod_auth_core_profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- Foreign relations for "serverpod_auth_core_session" table
--
ALTER TABLE ONLY "serverpod_auth_core_session"
    ADD CONSTRAINT "serverpod_auth_core_session_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR aneshannnn
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aneshannnn', '20261217174651758', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261217174651758', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
