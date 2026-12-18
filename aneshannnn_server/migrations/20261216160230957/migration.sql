BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "player_progress" ADD COLUMN "selectedTitle" text;
ALTER TABLE "player_progress" ADD COLUMN "unlockedTitlesJson" text NOT NULL DEFAULT '["Novice Explorer"]'::text;

--
-- MIGRATION VERSION FOR aneshannnn
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aneshannnn', '20261216160230957', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216160230957', "timestamp" = now();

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
