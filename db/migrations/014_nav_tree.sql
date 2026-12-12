-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 014_nav_tree.sql — make the navigation tree editable, not just storable.
--
-- navigation_items has always had parent_id, and cms.nav_children recurses, so
-- a nested menu already renders — the seeded footer is two levels deep. What
-- was missing was the ability to *change* the shape:
--
--   1. cms.nav_item_update takes label, href, icon and new-tab. It cannot
--      re-parent, so an item could be born under a parent but never moved
--      under one afterwards.
--
--   2. cms.nav_item_reorder renumbered every row in the menu from 1..n,
--      ignoring depth — while nav_item_create numbers within a parent. With
--      two levels the two disagreed and siblings interleaved.
--
-- Re-parenting is a new function rather than a parameter on nav_item_update,
-- because NULL is a meaningful parent_id — it means "top level" — so an
-- optional argument could not tell "leave it where it is" from "move it to
-- the top". A separate verb has no such ambiguity.
-- ============================================================================

SET search_path = cms, public;
