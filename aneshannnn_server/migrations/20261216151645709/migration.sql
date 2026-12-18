BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE TABLE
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
    "pointsAwarded" bigint NOT NULL,
    "submittedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "expedition_geo_guess_unique_idx" ON "expedition_geo_guesses" USING btree ("expeditionId", "heritageSiteId", "userProfileId");

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "expedition_geo_guesses"
    ADD CONSTRAINT "expedition_geo_guesses_fk_0"
    FOREIGN KEY("expeditionId")
    REFERENCES "expeditions"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "expedition_states"
    ADD CONSTRAINT "expedition_states_fk_0"
    FOREIGN KEY("expeditionId")
    REFERENCES "expeditions"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR aneshannnn
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aneshannnn', '20261216151645709', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216151645709', "timestamp" = now();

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
