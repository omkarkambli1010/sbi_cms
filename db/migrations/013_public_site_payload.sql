-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 013_public_site_payload.sql — the chrome, on its own.
--
-- The header and footer render on every marketing route, not just the home
-- page. They are already inside cms.public_page_payload because that document
-- carries `settings`, `menus` and `footer` alongside the page's sections —
-- but a /blogs page asking for the home page's payload just to find out what
-- the wordmark says would be reading the wrong thing and would couple two
-- unrelated caches together.
--
-- So the chrome gets its own call. The two share every helper, so there is no
-- second definition of what a menu or a media reference looks like: only a
-- second door into the same functions.
-- ============================================================================

SET search_path = cms, public;
