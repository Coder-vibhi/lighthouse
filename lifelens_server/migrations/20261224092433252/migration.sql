BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "scan_history_entry" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid,
    "mode" text NOT NULL,
    "text" text NOT NULL,
    "languageCode" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "scan_history_user_created_idx" ON "scan_history_entry" USING btree ("userId", "createdAt");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "user_preference" (
    "id" bigserial PRIMARY KEY,
    "userId" uuid,
    "languageCode" text NOT NULL DEFAULT 'en'::text,
    "speechRate" double precision NOT NULL DEFAULT 0.95,
    "selectedVoiceName" text NOT NULL DEFAULT ''::text,
    "cloudConsentGranted" boolean NOT NULL DEFAULT false,
    "historyEnabled" boolean NOT NULL DEFAULT false,
    "respectTalkBack" boolean NOT NULL DEFAULT true,
    "useExpressiveAiVoice" boolean NOT NULL DEFAULT true,
    "geminiVoiceName" text NOT NULL DEFAULT 'Aoede'::text,
    "nightVisionEnabled" boolean NOT NULL DEFAULT false,
    "autoNightVision" boolean NOT NULL DEFAULT true,
    "wakeWordEnabled" boolean NOT NULL DEFAULT true,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "user_preference_user_idx" ON "user_preference" USING btree ("userId");


--
-- MIGRATION VERSION FOR lifelens
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('lifelens', '20261224092433252', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261224092433252', "timestamp" = now();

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
