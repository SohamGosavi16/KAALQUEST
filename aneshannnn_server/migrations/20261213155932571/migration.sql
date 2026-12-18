BEGIN;

--
-- ACTION CREATE TABLE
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
    "xpAwarded" bigint NOT NULL DEFAULT 0,
    "submittedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "verifiedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "submission_challenge_user_idx" ON "challenge_submissions" USING btree ("challengeId", "userProfileId");
CREATE INDEX "submission_expedition_idx" ON "challenge_submissions" USING btree ("expeditionId");
CREATE INDEX "submission_status_idx" ON "challenge_submissions" USING btree ("verificationStatus");

--
-- ACTION CREATE TABLE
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
    "isActive" boolean NOT NULL DEFAULT true,
    "orderIndex" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "challenge_site_type_idx" ON "challenges" USING btree ("heritageSiteId", "type");
CREATE INDEX "challenge_site_order_idx" ON "challenges" USING btree ("heritageSiteId", "orderIndex");

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "heritage_sites" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "slug" text NOT NULL,
    "description" text NOT NULL,
    "city" text NOT NULL,
    "state" text NOT NULL,
    "country" text NOT NULL DEFAULT 'India'::text,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "geofenceRadiusMeters" double precision NOT NULL DEFAULT 150.0,
    "era" text,
    "category" text NOT NULL,
    "coverImageStoragePath" text,
    "isActive" boolean NOT NULL DEFAULT true,
    "isVerified" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "heritage_site_slug_idx" ON "heritage_sites" USING btree ("slug");
CREATE INDEX "heritage_site_city_idx" ON "heritage_sites" USING btree ("city");
CREATE INDEX "heritage_site_geo_idx" ON "heritage_sites" USING btree ("latitude", "longitude");
CREATE INDEX "heritage_site_active_idx" ON "heritage_sites" USING btree ("isActive");

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
--
CREATE TABLE "player_progress" (
    "id" bigserial PRIMARY KEY,
    "userProfileId" bigint NOT NULL,
    "totalXp" bigint NOT NULL DEFAULT 0,
    "level" bigint NOT NULL DEFAULT 1,
    "rankTitle" text NOT NULL DEFAULT 'Novice Explorer'::text,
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "challenges"
    ADD CONSTRAINT "challenges_fk_0"
    FOREIGN KEY("heritageSiteId")
    REFERENCES "heritage_sites"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "historical_facts"
    ADD CONSTRAINT "historical_facts_fk_0"
    FOREIGN KEY("heritageSiteId")
    REFERENCES "heritage_sites"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "player_progress"
    ADD CONSTRAINT "player_progress_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profiles"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR aneshannnn
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aneshannnn', '20261213155932571', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261213155932571', "timestamp" = now();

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
