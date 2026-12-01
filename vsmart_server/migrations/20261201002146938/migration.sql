BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "activity_log" (
    "id" bigserial PRIMARY KEY,
    "actorUserId" bigint,
    "action" text NOT NULL,
    "targetType" text NOT NULL,
    "targetId" text,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "activity_log_created_idx" ON "activity_log" USING btree ("createdAt");


--
-- MIGRATION VERSION FOR vsmart
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('vsmart', '20261201002146938', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261201002146938', "timestamp" = now();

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
