-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 010_username_login.sql — sign in with a numeric username, not an email.
--
-- 001 made the email address the login identity and constrained it to look
-- like an email. The dashboard is for SBI Securities staff, who are
-- identified by a numeric staff code, so the identity moves to `username`:
-- digits only, unique, and the thing the sign-in form asks for.
--
-- The email column stays, because an administrator still has a contact
-- address and the media library records who uploaded what — but it is now
-- optional, and it is no longer how anyone signs in.
--
-- Two functions are dropped rather than replaced: CREATE OR REPLACE cannot
-- rename an input parameter or change a return type, and both change here.
-- ============================================================================

SET search_path = cms, public;

-- ---------------------------------------------------------------------------
-- schema
-- ---------------------------------------------------------------------------

ALTER TABLE cms.admin_users
  ADD COLUMN IF NOT EXISTS username TEXT;

-- Digits only, and long enough to be a staff code rather than a typo.
ALTER TABLE cms.admin_users
  DROP CONSTRAINT IF EXISTS admin_users_username_check;

ALTER TABLE cms.admin_users
  ADD CONSTRAINT admin_users_username_check
  CHECK (username IS NULL OR username ~ '^[0-9]{4,20}$');

-- A plain unique index, not a partial one: PostgreSQL already treats NULLs as
-- distinct, so accounts without a username coexist, and ON CONFLICT (username)
-- can infer this index without having to repeat a predicate.
CREATE UNIQUE INDEX IF NOT EXISTS admin_users_username_key
  ON cms.admin_users (username);

-- An account created before this migration has no username and therefore
-- cannot sign in. That is deliberate: inventing one from the email address
-- would silently hand somebody a credential nobody chose.
ALTER TABLE cms.admin_users ALTER COLUMN email DROP NOT NULL;

ALTER TABLE cms.admin_users
  DROP CONSTRAINT IF EXISTS admin_users_email_check;

ALTER TABLE cms.admin_users
  ADD CONSTRAINT admin_users_email_check
  CHECK (email IS NULL OR email ~ '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$');
