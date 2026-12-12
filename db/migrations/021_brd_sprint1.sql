-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 021_brd_sprint1.sql — Sprint 1 BRD: what the CMS stores and enforces.
--
--   Explore our world      4 cards on the page, never fewer
--   Fund It / Purpose      "open link in a new window"
--   Analysis you can trust report date set automatically
--   Daily Market Digest    list order is the ranking; first story is the large card
--   Stop Scrolling         one shared copy (the home page's) on every page
--
-- New function parameters are appended with defaults, because the seeds call
-- these routines positionally.
-- ============================================================================

SET search_path = cms, public;

-- --------------------------------------------------------------------------
-- Open link in a new window
-- --------------------------------------------------------------------------
ALTER TABLE cms.purpose_cards  ADD COLUMN IF NOT EXISTS cta_new_tab BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE cms.offering_cards ADD COLUMN IF NOT EXISTS cta_new_tab BOOLEAN NOT NULL DEFAULT FALSE;

-- --------------------------------------------------------------------------
-- News: order is the ranking. Move any current lead to the top first, so the
-- large card does not change when the sort stops looking at is_lead.
-- --------------------------------------------------------------------------
UPDATE cms.news_items AS n
   SET display_order = (SELECT min(m.display_order) - 1
                          FROM cms.news_items m WHERE m.section_id = n.section_id)
 WHERE n.is_lead
   AND EXISTS (SELECT 1 FROM cms.news_items m
                WHERE m.section_id = n.section_id
                  AND (m.display_order, m.id) < (n.display_order, n.id));
