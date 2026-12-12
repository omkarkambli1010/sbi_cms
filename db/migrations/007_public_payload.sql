-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 007_public_payload.sql — the whole home page as one JSONB document.
--
-- 002 shipped a cms.public_page_payload that only knew about the tables 001
-- created (hero, navigation, SEO). Fourteen folds later it returns a fraction
-- of the page, so it is replaced here rather than extended: a partial payload
-- that looks complete is worse than none.
--
-- Why one document rather than a route per fold: the public site renders this
-- page on every cold request. Seventeen round trips would put the database in
-- the critical path seventeen times; one prepared call does not.
--
-- What the caller never sees: inactive rows, banners outside their window,
-- media ids without their URL, and every bookkeeping column (created_at,
-- updated_at, display_order is kept only where the site orders client-side).
-- The API route is therefore a pass-through with no shaping of its own.
--
-- Key style is camelCase, matching the TypeScript that consumes it, so the
-- site maps the payload onto its existing prop names without a translation
-- layer that could silently drop a field.
-- ============================================================================

SET search_path = cms, public;
