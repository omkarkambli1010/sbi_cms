-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 012_session_create_search_path.sql — qualify one call.
--
-- cms.session_create called `try_cast_inet(p_ip_address)` with no schema. That
-- resolved fine while 002 was being applied, because the migration file opens
-- with `SET search_path = cms, public` — but that is a setting on the session
-- doing the applying, not on the function. At runtime the application connects
-- with the default search_path (`"$user", public`), cms is not on it, and the
-- call fails with 42883 undefined_function.
--
-- It only ever surfaced on a successful sign-in: every failing login returns
-- before a session is created, so the first person to type the right password
-- was always going to be the one to find it.
--
-- Every other cross-function call in the schema is already qualified — this
-- was the only one — so the fix is to make this one match, rather than to
-- pin a search_path the rest of the schema does not rely on.
-- ============================================================================

SET search_path = cms, public;
