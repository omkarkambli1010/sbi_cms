-- ============================================================================
-- 023_sector_sprint2.sql — the Sector Snapshot page is Sprint 2.
--
-- The page is hidden from the CMS: no public payload, no section list, not in
-- the Overview counts. Anything already stored is kept.
--
-- A rule in the routines, not pages.is_active = FALSE: on a new machine the
-- seeds run after the migrations, so a flag set here could not cover rows that
-- do not exist yet.
--
-- To bring it back in Sprint 2: add a migration that makes cms.page_in_cms()
-- return TRUE, then uncomment SECTOR in pages.ts, the Sector block in
-- scripts/generate-pages-seed.mjs, db/seeds/006_sector.sql and the 'sector'
-- entry in db/seeds/007_inner_shared.sql, and run
-- `node scripts/sync-registry.mjs` and `npm run db:seed` as needed.
-- ============================================================================

SET search_path = cms, public;

CREATE OR REPLACE FUNCTION cms.page_in_cms(p_page_slug TEXT)
RETURNS BOOLEAN
LANGUAGE sql
IMMUTABLE
AS $$ SELECT btrim(p_page_slug) <> 'sector'; $$;

CREATE OR REPLACE FUNCTION cms.section_list_by_page(p_page_slug TEXT)
RETURNS TABLE (
  id            BIGINT,
  section_key   TEXT,
  name          TEXT,
  display_order INTEGER,
  is_active     BOOLEAN,
  updated_at    TIMESTAMPTZ
)
LANGUAGE sql
STABLE
AS $$
  SELECT s.id, s.section_key, s.name, s.display_order, s.is_active, s.updated_at
    FROM cms.page_sections s
    JOIN cms.pages p ON p.id = s.page_id
   WHERE p.slug = btrim(p_page_slug)
     AND cms.page_in_cms(p.slug)
     AND cms.section_in_cms(s.section_key)
   ORDER BY s.display_order, s.id;
$$;

CREATE OR REPLACE FUNCTION cms.public_page_payload(p_page_slug TEXT)
RETURNS JSONB
LANGUAGE sql
STABLE
AS $$
  SELECT CASE
           WHEN full_page.doc IS NULL THEN NULL
           ELSE jsonb_set(full_page.doc, '{sections}', coalesce((
                  SELECT jsonb_agg(e.section ORDER BY e.position)
                    FROM jsonb_array_elements(full_page.doc -> 'sections')
                         WITH ORDINALITY AS e(section, position)
                   WHERE cms.section_in_cms(e.section ->> 'key')
                ), '[]'::jsonb))
         END
    FROM (SELECT CASE WHEN cms.page_in_cms(p_page_slug)
                      THEN cms.public_page_payload_all(p_page_slug)
                 END AS doc) AS full_page;
$$;

/* The sections of pages the CMS manages, for the counts below. */
CREATE OR REPLACE FUNCTION cms.managed_section_ids()
RETURNS SETOF BIGINT
LANGUAGE sql
STABLE
AS $$
  SELECT s.id
    FROM cms.page_sections s
    JOIN cms.pages p ON p.id = s.page_id
   WHERE cms.page_in_cms(p.slug) AND cms.section_in_cms(s.section_key);
$$;

CREATE OR REPLACE FUNCTION cms.overview_counts()
RETURNS TABLE (
  label    TEXT,
  total    BIGINT,
  inactive BIGINT
)
LANGUAGE sql
STABLE
AS $$
  SELECT 'Sections'::TEXT, count(*), count(*) FILTER (WHERE NOT is_active)
    FROM cms.page_sections WHERE id IN (SELECT cms.managed_section_ids())
  UNION ALL
  SELECT 'Media assets', count(*), count(*) FILTER (WHERE NOT is_active)
    FROM cms.media_assets
  UNION ALL
  SELECT 'Navigation links', count(*), count(*) FILTER (WHERE NOT is_active)
    FROM cms.navigation_items
  UNION ALL
  SELECT 'Administrators', count(*), count(*) FILTER (WHERE NOT is_active)
    FROM cms.admin_users
  UNION ALL
  -- IPOs come from CMOTS for now:
  -- SELECT 'IPOs', count(*), count(*) FILTER (WHERE NOT is_active) FROM cms.ipo_items
  -- UNION ALL
  SELECT 'Offering cards', count(*), count(*) FILTER (WHERE NOT is_active)
    FROM cms.offering_cards
  UNION ALL
  SELECT 'Research reports', count(*), count(*) FILTER (WHERE NOT r.is_active)
    FROM cms.research_reports r
    JOIN cms.section_tabs t ON t.id = r.tab_id
   WHERE t.section_id IN (SELECT cms.managed_section_ids())
  UNION ALL
  SELECT 'Lessons', count(*), count(*) FILTER (WHERE NOT is_active) FROM cms.lessons
  UNION ALL
  SELECT 'News stories', count(*), count(*) FILTER (WHERE NOT is_active) FROM cms.news_items
  UNION ALL
  SELECT 'Testimonials', count(*), count(*) FILTER (WHERE NOT is_active) FROM cms.testimonials
  UNION ALL
  SELECT 'Pricing plans', count(*), count(*) FILTER (WHERE NOT is_active) FROM cms.pricing_plans
  UNION ALL
  SELECT 'FAQs', count(*), count(*) FILTER (WHERE NOT is_active)
    FROM cms.faq_items WHERE section_id IN (SELECT cms.managed_section_ids())
  UNION ALL
  SELECT 'Promotional banners', count(*), count(*) FILTER (WHERE NOT is_active)
    FROM cms.promo_banners WHERE section_id IN (SELECT cms.managed_section_ids());
$$;

-- --------------------------------------------------------------------------
-- the 016 boundary, re-applied to what this migration created
-- --------------------------------------------------------------------------
DO $boundary$
DECLARE
  r RECORD;
BEGIN
  FOR r IN
    SELECT p.oid::regprocedure AS sig
      FROM pg_proc p
      JOIN pg_namespace n ON n.oid = p.pronamespace
     WHERE n.nspname = 'cms'
       AND p.prokind = 'f'
       AND NOT EXISTS (SELECT 1 FROM pg_depend d WHERE d.objid = p.oid AND d.deptype = 'e')
  LOOP
    EXECUTE format('ALTER FUNCTION %s SECURITY DEFINER SET search_path = cms, public', r.sig);
    EXECUTE format('REVOKE ALL ON FUNCTION %s FROM PUBLIC', r.sig);
  END LOOP;
END
$boundary$;

DO $grants$
BEGIN
  IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'sbi_cms_api') THEN
    GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA cms TO sbi_cms_api;
    REVOKE ALL ON ALL TABLES IN SCHEMA cms FROM sbi_cms_api;
  END IF;
END
$grants$;
