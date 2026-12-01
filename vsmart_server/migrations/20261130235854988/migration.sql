BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "location_point" (
    "id" bigserial PRIMARY KEY,
    "userId" bigint NOT NULL,
    "deviceId" bigint,
    "latitude" double precision NOT NULL,
    "longitude" double precision NOT NULL,
    "accuracy" double precision,
    "recordedAt" timestamp without time zone NOT NULL,
    "source" text NOT NULL,
    "syncId" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "location_user_recorded_idx" ON "location_point" USING btree ("userId", "recordedAt");
CREATE UNIQUE INDEX "location_sync_id_idx" ON "location_point" USING btree ("syncId");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "location_point"
    ADD CONSTRAINT "location_point_fk_0"
    FOREIGN KEY("userId")
    REFERENCES "user"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR vsmart
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('vsmart', '20261130235854988', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261130235854988', "timestamp" = now();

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
