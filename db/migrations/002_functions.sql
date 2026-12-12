-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 002_functions.sql — CRUD surface
--
-- The application calls these and nothing else; there is no ad-hoc SQL in the
-- API layer. Naming is <entity>_<verb>, and every mutating function returns the
-- affected row so the caller never needs a follow-up SELECT.
--
-- All are SECURITY INVOKER (the default). They exist to centralise and name the
-- operations, not to escalate privilege — the app role already owns these
-- tables, and SECURITY DEFINER here would only widen the blast radius of an
-- injection bug without buying anything.
-- ============================================================================

SET search_path = cms, public;
