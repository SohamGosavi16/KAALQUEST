BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "heritage_sites" ADD COLUMN "district" text;
ALTER TABLE "heritage_sites" ADD COLUMN "taluka" text;
ALTER TABLE "heritage_sites" ADD COLUMN "protectionCategory" text;
ALTER TABLE "heritage_sites" ADD COLUMN "isUnesco" boolean NOT NULL DEFAULT false;
ALTER TABLE "heritage_sites" ADD COLUMN "sourceReference" text;
ALTER TABLE "heritage_sites" ADD COLUMN "architecturalStyle" text;
ALTER TABLE "heritage_sites" ADD COLUMN "historicalSignificance" text;
CREATE INDEX "heritage_site_district_idx" ON "heritage_sites" USING btree ("district");

--
-- MIGRATION VERSION FOR aneshannnn
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aneshannnn', '20261216162215267', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216162215267', "timestamp" = now();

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
