BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "media_asset" (
    "id" bigserial PRIMARY KEY,
    "ownerId" bigint NOT NULL,
    "kind" text NOT NULL,
    "mimeType" text NOT NULL,
    "objectKey" text NOT NULL,
    "sizeBytes" bigint NOT NULL,
    "expiresAt" timestamp without time zone,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "media_owner_created_idx" ON "media_asset" USING btree ("ownerId", "createdAt");
CREATE UNIQUE INDEX "media_object_key_idx" ON "media_asset" USING btree ("objectKey");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "media_asset"
    ADD CONSTRAINT "media_asset_fk_0"
    FOREIGN KEY("ownerId")
    REFERENCES "user"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR vsmart
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('vsmart', '20261201001705812', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261201001705812', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261015164015382', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261015164015382', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260924105232991', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260924105232991', "timestamp" = now();


COMMIT;
