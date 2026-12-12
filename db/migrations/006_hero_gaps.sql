-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 006_hero_gaps.sql — the four hero operations 002 left out.
--
-- Every content entity is meant to expose the same seven operations. The hero
-- does not: 002 gave hero_rotating_lines a _get-less set, and hero_kpis no
-- _create, _get or _delete at all. The Hero dashboard screen needs all four,
-- and a set of operations that is complete for nineteen entities and short for
-- one is the kind of gap a screen discovers at runtime.
--
-- Nothing here changes an existing function; 002 is left exactly as applied.
-- ============================================================================

SET search_path = cms, public;
