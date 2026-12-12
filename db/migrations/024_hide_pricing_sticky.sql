-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 024_hide_pricing_sticky.sql — Pricing and Sticky Nudge leave the CMS.
--
-- Neither is in the Sprint 1 BRD: the plans will come from the Brokerage Plans
-- CMS in a later sprint, and the sticky nudge has no CMS requirement. Their
-- rows and tables stay untouched; section_in_cms() just stops listing them, so
-- the dashboard, the overview counts and the public payload skip them, the
-- same way market-pulse and ipos are skipped.
--
-- To bring one back: remove its key from the list below and uncomment its
-- entry in src/server/cms/registry.ts and cms-backend's registry.json.
-- ============================================================================

SET search_path = cms, public;
