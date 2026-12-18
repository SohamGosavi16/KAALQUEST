BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "mystery_locations" (
    "id" bigserial PRIMARY KEY,
    "heritageSiteId" bigint NOT NULL,
    "title" text NOT NULL,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "panoramaId" text,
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "mystery_locations"
    ADD CONSTRAINT "mystery_locations_fk_0"
    FOREIGN KEY("heritageSiteId")
    REFERENCES "heritage_sites"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "street_view_games"
    ADD CONSTRAINT "street_view_games_fk_0"
    FOREIGN KEY("userProfileId")
    REFERENCES "user_profiles"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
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
-- MIGRATION VERSION FOR aneshannnn
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aneshannnn', '20261216093300487', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216093300487', "timestamp" = now();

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
