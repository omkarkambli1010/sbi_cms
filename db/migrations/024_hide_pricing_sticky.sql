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

CREATE OR REPLACE FUNCTION cms.section_in_cms(p_section_key TEXT)
RETURNS BOOLEAN
LANGUAGE sql
IMMUTABLE
AS $$ SELECT p_section_key NOT IN ('market-pulse', 'ipos', 'pricing', 'sticky-nudge'); $$;
