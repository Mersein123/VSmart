BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "tutor_invitation" (
    "id" bigserial PRIMARY KEY,
    "inviterId" bigint NOT NULL,
    "inviteeId" bigint NOT NULL,
    "tokenHash" text NOT NULL,
    "status" text NOT NULL,
    "expiresAt" timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "usedAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "tutor_invitation_invitee_status_idx" ON "tutor_invitation" USING btree ("inviteeId", "status");
CREATE INDEX "tutor_invitation_inviter_idx" ON "tutor_invitation" USING btree ("inviterId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "tutor_relation" (
    "id" bigserial PRIMARY KEY,
    "tutorId" bigint NOT NULL,
    "userId" bigint NOT NULL,
    "status" text NOT NULL,
    "canViewLocation" boolean NOT NULL,
    "canViewImages" boolean NOT NULL,
    "canMessage" boolean NOT NULL,
    "canReceiveAlerts" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "tutor_relation_unique_idx" ON "tutor_relation" USING btree ("tutorId", "userId");
CREATE INDEX "tutor_relation_user_status_idx" ON "tutor_relation" USING btree ("userId", "status");
CREATE INDEX "tutor_relation_tutor_status_idx" ON "tutor_relation" USING btree ("tutorId", "status");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "tutor_invitation"
    ADD CONSTRAINT "tutor_invitation_fk_0"
    FOREIGN KEY("inviterId")
    REFERENCES "user"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "tutor_invitation"
    ADD CONSTRAINT "tutor_invitation_fk_1"
    FOREIGN KEY("inviteeId")
    REFERENCES "user"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "tutor_relation"
    ADD CONSTRAINT "tutor_relation_fk_0"
    FOREIGN KEY("tutorId")
    REFERENCES "user"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;
ALTER TABLE ONLY "tutor_relation"
    ADD CONSTRAINT "tutor_relation_fk_1"
    FOREIGN KEY("userId")
    REFERENCES "user"("id")
    ON DELETE NO ACTION
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR vsmart
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('vsmart', '20261130235157175', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261130235157175', "timestamp" = now();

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
