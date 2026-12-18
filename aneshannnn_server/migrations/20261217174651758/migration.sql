BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "challenge_submissions" ADD COLUMN "explanation" text;
ALTER TABLE "challenge_submissions" ADD COLUMN "sourceAttribution" text;
ALTER TABLE "challenge_submissions" ADD COLUMN "correctAnswer" text;
--
-- ACTION ALTER TABLE
--
ALTER TABLE "challenges" ADD COLUMN "referenceImageUrl" text;
ALTER TABLE "challenges" ADD COLUMN "explanation" text;
ALTER TABLE "challenges" ADD COLUMN "sourceAttribution" text;
ALTER TABLE "challenges" ADD COLUMN "mode" text;
ALTER TABLE "challenges" ADD COLUMN "challengeSubtype" text;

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
