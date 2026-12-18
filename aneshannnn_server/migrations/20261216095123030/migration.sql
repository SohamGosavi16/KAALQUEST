BEGIN;

--
-- ACTION CREATE TABLE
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
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "heritage_enrichments"
    ADD CONSTRAINT "heritage_enrichments_fk_0"
    FOREIGN KEY("heritageSiteId")
    REFERENCES "heritage_sites"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR aneshannnn
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('aneshannnn', '20261216095123030', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261216095123030', "timestamp" = now();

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
