BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "heritage_sites" ADD COLUMN "unescoId" text;
ALTER TABLE "heritage_sites" ADD COLUMN "parentUnescoId" text;
ALTER TABLE "heritage_sites" ADD COLUMN "region" text;
ALTER TABLE "heritage_sites" ADD COLUMN "unescoCategory" text;
ALTER TABLE "heritage_sites" ADD COLUMN "yearInscribed" bigint;
ALTER TABLE "heritage_sites" ADD COLUMN "unescoUrl" text;
ALTER TABLE "heritage_sites" ADD COLUMN "componentsJson" text;
ALTER TABLE "heritage_sites" ADD COLUMN "attribution" text;
ALTER TABLE "heritage_sites" ADD COLUMN "isComponent" boolean NOT NULL DEFAULT false;
ALTER TABLE "heritage_sites" ADD COLUMN "externalImageUrl" text;
CREATE INDEX "heritage_site_country_idx" ON "heritage_sites" USING btree ("country");
CREATE INDEX "heritage_site_unesco_idx" ON "heritage_sites" USING btree ("unescoId");
CREATE INDEX "heritage_site_unesco_cat_idx" ON "heritage_sites" USING btree ("unescoCategory");

--
-- MIGRATION VERSION FOR aneshannnn
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aneshannnn', '20261217151244565', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261217151244565', "timestamp" = now();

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
