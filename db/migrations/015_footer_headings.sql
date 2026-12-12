-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 015_footer_headings.sql — the footer's two hardcoded headings.
--
-- Everything else the footer renders is already editable: the address, phone
-- and e-mail are in site_settings; the link columns are navigation_menus; the
-- index letters, keyword chips and legal blocks have had their own tables
-- since 003. Two strings were still literals in Footer.tsx — "Connect with
-- us" over the social icons and "Stocks" over the A-Z — so those two were the
-- only things on the fold an editor could not change.
--
-- They go in site_settings rather than a new table, following the precedent
-- search_placeholder already set: a handful of site-wide interface strings,
-- one row, one screen. A table per string would be worse.
-- ============================================================================

SET search_path = cms, public;

ALTER TABLE cms.site_settings
  ADD COLUMN IF NOT EXISTS connect_label TEXT NOT NULL DEFAULT '';

ALTER TABLE cms.site_settings
  ADD COLUMN IF NOT EXISTS stocks_heading TEXT NOT NULL DEFAULT '';

-- Seed the values the footer renders today, so applying this migration on its
-- own changes nothing on the page.
UPDATE cms.site_settings
   SET connect_label  = coalesce(nullif(connect_label, ''),  'Connect with us'),
       stocks_heading = coalesce(nullif(stocks_heading, ''), 'Stocks')
 WHERE id;
