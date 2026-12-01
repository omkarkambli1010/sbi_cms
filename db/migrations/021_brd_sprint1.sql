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
-- Explore our world: hiding or deleting may not leave fewer than 4 showing.
-- More than 4 may be active — that is how a card is swapped in without ever
-- dropping to 3 — and the payload takes the first 4 in order.
-- --------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION cms.bento_keep_four(p_id BIGINT)
RETURNS VOID
LANGUAGE plpgsql
AS $$
DECLARE
  v_card cms.bento_cards;
BEGIN
  SELECT * INTO v_card FROM cms.bento_cards WHERE id = p_id;
  IF NOT FOUND OR NOT v_card.is_active THEN
    RETURN;
  END IF;

  -- Serialises two editors hiding different cards at the same moment.
  PERFORM 1 FROM cms.page_sections WHERE id = v_card.section_id FOR UPDATE;

  IF (SELECT count(*) FROM cms.bento_cards
       WHERE section_id = v_card.section_id AND is_active) <= 4 THEN
    RAISE EXCEPTION 'The page always shows 4 cards. Show another card first, then hide or delete this one.'
      USING ERRCODE = 'restrict_violation';
  END IF;
END;
$$;

CREATE OR REPLACE FUNCTION cms.bento_card_set_active(p_id BIGINT, p_is_active BOOLEAN)
RETURNS cms.bento_cards
LANGUAGE plpgsql
AS $$
DECLARE v_row cms.bento_cards;
BEGIN
  IF NOT coalesce(p_is_active, FALSE) THEN
    PERFORM cms.bento_keep_four(p_id);
  END IF;
  UPDATE cms.bento_cards SET is_active = p_is_active WHERE id = p_id RETURNING * INTO v_row;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'Bento card % not found', p_id USING ERRCODE = 'no_data_found';
  END IF;
  RETURN v_row;
END;
$$;

CREATE OR REPLACE FUNCTION cms.bento_card_delete(p_id BIGINT)
RETURNS BOOLEAN
LANGUAGE plpgsql
AS $$
BEGIN
  PERFORM cms.bento_keep_four(p_id);
  DELETE FROM cms.bento_cards WHERE id = p_id;
  RETURN FOUND;
END;
$$;

-- --------------------------------------------------------------------------
-- Open link in a new window
-- --------------------------------------------------------------------------
ALTER TABLE cms.purpose_cards  ADD COLUMN IF NOT EXISTS cta_new_tab BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE cms.offering_cards ADD COLUMN IF NOT EXISTS cta_new_tab BOOLEAN NOT NULL DEFAULT FALSE;

-- The old signatures go, or a call that relies on defaults would match both.
DROP FUNCTION IF EXISTS cms.purpose_card_create(BIGINT, TEXT, TEXT, TEXT, TEXT, TEXT, BIGINT, INTEGER);
DROP FUNCTION IF EXISTS cms.purpose_card_update(BIGINT, TEXT, TEXT, TEXT, TEXT, BIGINT);
DROP FUNCTION IF EXISTS cms.offering_create(BIGINT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, INTEGER, BIGINT, BIGINT, INTEGER);
DROP FUNCTION IF EXISTS cms.offering_update(BIGINT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, TEXT, INTEGER, BIGINT, BIGINT);

CREATE OR REPLACE FUNCTION cms.purpose_card_create(
  p_section_id    BIGINT,
  p_slug          TEXT,
  p_title         TEXT,
  p_lede          TEXT    DEFAULT '',
  p_cta_label     TEXT    DEFAULT '',
  p_cta_href      TEXT    DEFAULT NULL,
  p_art_media_id  BIGINT  DEFAULT NULL,
  p_display_order INTEGER DEFAULT NULL,
  p_cta_new_tab   BOOLEAN DEFAULT FALSE
)
RETURNS cms.purpose_cards
LANGUAGE plpgsql
AS $$
DECLARE v_row cms.purpose_cards;
BEGIN
  INSERT INTO cms.purpose_cards (section_id, slug, title, lede, cta_label, cta_href, art_media_id, display_order, cta_new_tab)
  VALUES (
    p_section_id, btrim(p_slug), btrim(p_title), coalesce(p_lede, ''),
    coalesce(p_cta_label, ''), nullif(btrim(coalesce(p_cta_href, '')), ''), p_art_media_id,
    coalesce(p_display_order,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.purpose_cards WHERE section_id = p_section_id)),
    coalesce(p_cta_new_tab, FALSE)
  )
  RETURNING * INTO v_row;
  RETURN v_row;
END;
$$;

CREATE OR REPLACE FUNCTION cms.purpose_card_update(
  p_id           BIGINT,
  p_title        TEXT,
  p_lede         TEXT    DEFAULT '',
  p_cta_label    TEXT    DEFAULT '',
  p_cta_href     TEXT    DEFAULT NULL,
  p_art_media_id BIGINT  DEFAULT NULL,
  p_cta_new_tab  BOOLEAN DEFAULT FALSE
)
RETURNS cms.purpose_cards
LANGUAGE plpgsql
AS $$
DECLARE v_row cms.purpose_cards;
BEGIN
  UPDATE cms.purpose_cards
     SET title = btrim(p_title), lede = coalesce(p_lede, ''),
         cta_label = coalesce(p_cta_label, ''),
         cta_href = nullif(btrim(coalesce(p_cta_href, '')), ''),
         art_media_id = p_art_media_id,
         cta_new_tab = coalesce(p_cta_new_tab, FALSE)
   WHERE id = p_id RETURNING * INTO v_row;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'Purpose card % not found', p_id USING ERRCODE = 'no_data_found';
  END IF;
  RETURN v_row;
END;
$$;

CREATE OR REPLACE FUNCTION cms.offering_create(
  p_tab_id              BIGINT,
  p_slug                TEXT,
  p_title               TEXT,
  p_lede                TEXT    DEFAULT '',
  p_highlight_lead      TEXT    DEFAULT '',
  p_highlight           TEXT    DEFAULT '',
  p_cta_label           TEXT    DEFAULT '',
  p_cta_label_mobile    TEXT    DEFAULT '',
  p_cta_href            TEXT    DEFAULT NULL,
  p_mobile_order        INTEGER DEFAULT 0,
  p_art_media_id        BIGINT  DEFAULT NULL,
  p_art_mobile_media_id BIGINT  DEFAULT NULL,
  p_display_order       INTEGER DEFAULT NULL,
  p_cta_new_tab         BOOLEAN DEFAULT FALSE
)
RETURNS cms.offering_cards
LANGUAGE plpgsql
AS $$
DECLARE v_row cms.offering_cards;
BEGIN
  INSERT INTO cms.offering_cards (
    tab_id, slug, title, lede, highlight_lead, highlight,
    cta_label, cta_label_mobile, cta_href, mobile_order,
    art_media_id, art_mobile_media_id, display_order, cta_new_tab
  )
  VALUES (
    p_tab_id, btrim(p_slug), btrim(p_title), coalesce(p_lede, ''),
    coalesce(p_highlight_lead, ''), coalesce(p_highlight, ''),
    coalesce(p_cta_label, ''), coalesce(p_cta_label_mobile, ''),
    nullif(btrim(coalesce(p_cta_href, '')), ''), coalesce(p_mobile_order, 0),
    p_art_media_id, p_art_mobile_media_id,
    coalesce(p_display_order,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.offering_cards WHERE tab_id = p_tab_id)),
    coalesce(p_cta_new_tab, FALSE)
  )
  RETURNING * INTO v_row;
  RETURN v_row;
END;
$$;

CREATE OR REPLACE FUNCTION cms.offering_update(
  p_id                  BIGINT,
  p_title               TEXT,
  p_lede                TEXT    DEFAULT '',
  p_highlight_lead      TEXT    DEFAULT '',
  p_highlight           TEXT    DEFAULT '',
  p_cta_label           TEXT    DEFAULT '',
  p_cta_label_mobile    TEXT    DEFAULT '',
  p_cta_href            TEXT    DEFAULT NULL,
  p_mobile_order        INTEGER DEFAULT 0,
  p_art_media_id        BIGINT  DEFAULT NULL,
  p_art_mobile_media_id BIGINT  DEFAULT NULL,
  p_cta_new_tab         BOOLEAN DEFAULT FALSE
)
RETURNS cms.offering_cards
LANGUAGE plpgsql
AS $$
DECLARE v_row cms.offering_cards;
BEGIN
  UPDATE cms.offering_cards
     SET title = btrim(p_title), lede = coalesce(p_lede, ''),
         highlight_lead = coalesce(p_highlight_lead, ''),
         highlight = coalesce(p_highlight, ''),
         cta_label = coalesce(p_cta_label, ''),
         cta_label_mobile = coalesce(p_cta_label_mobile, ''),
         cta_href = nullif(btrim(coalesce(p_cta_href, '')), ''),
         mobile_order = coalesce(p_mobile_order, 0),
         art_media_id = p_art_media_id,
         art_mobile_media_id = p_art_mobile_media_id,
         cta_new_tab = coalesce(p_cta_new_tab, FALSE)
   WHERE id = p_id RETURNING * INTO v_row;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'Offering card % not found', p_id USING ERRCODE = 'no_data_found';
  END IF;
  RETURN v_row;
END;
$$;

-- --------------------------------------------------------------------------
-- Report date: today in India when none is given; an edit keeps the date.
-- Signatures are unchanged, so the seeds can still supply historic dates.
-- --------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION cms.research_create(
  p_tab_id BIGINT, p_title TEXT, p_kind TEXT DEFAULT '',
  p_published_on DATE DEFAULT NULL, p_href TEXT DEFAULT NULL,
  p_cover_media_id BIGINT DEFAULT NULL, p_display_order INTEGER DEFAULT NULL
)
RETURNS cms.research_reports LANGUAGE plpgsql
AS $$
DECLARE v_row cms.research_reports;
BEGIN
  INSERT INTO cms.research_reports (tab_id, title, kind, published_on, href, cover_media_id, display_order)
  VALUES (p_tab_id, btrim(p_title), coalesce(p_kind, ''),
          coalesce(p_published_on, (now() AT TIME ZONE 'Asia/Kolkata')::DATE),
          nullif(btrim(coalesce(p_href, '')), ''), p_cover_media_id,
          coalesce(p_display_order,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.research_reports WHERE tab_id = p_tab_id)))
  RETURNING * INTO v_row;
  RETURN v_row;
END;
$$;

CREATE OR REPLACE FUNCTION cms.research_update(
  p_id BIGINT, p_title TEXT, p_kind TEXT DEFAULT '',
  p_published_on DATE DEFAULT NULL, p_href TEXT DEFAULT NULL,
  p_cover_media_id BIGINT DEFAULT NULL
)
RETURNS cms.research_reports LANGUAGE plpgsql
AS $$
DECLARE v_row cms.research_reports;
BEGIN
  UPDATE cms.research_reports
     SET title = btrim(p_title), kind = coalesce(p_kind, ''),
         published_on = coalesce(p_published_on, published_on),
         href = nullif(btrim(coalesce(p_href, '')), ''), cover_media_id = p_cover_media_id
   WHERE id = p_id RETURNING * INTO v_row;
  IF NOT FOUND THEN
    RAISE EXCEPTION 'Research report % not found', p_id USING ERRCODE = 'no_data_found';
  END IF;
  RETURN v_row;
END;
$$;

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

CREATE OR REPLACE FUNCTION cms.news_list(p_section_id BIGINT, p_only_active BOOLEAN DEFAULT FALSE)
RETURNS SETOF cms.news_items LANGUAGE sql STABLE
AS $$
  SELECT * FROM cms.news_items
   WHERE section_id = p_section_id AND (NOT p_only_active OR is_active)
   ORDER BY display_order, id;
$$;

CREATE OR REPLACE FUNCTION cms.news_reorder(p_section_id BIGINT, p_ids BIGINT[])
RETURNS SETOF cms.news_items LANGUAGE plpgsql
AS $$
BEGIN
  PERFORM cms.reorder_rows('cms.news_items', 'section_id', p_section_id, p_ids);
  RETURN QUERY SELECT * FROM cms.news_items
                WHERE section_id = p_section_id ORDER BY display_order, id;
END;
$$;

-- --------------------------------------------------------------------------
-- Public payload
--
-- Wrappers in the style of 019, so the large functions underneath are not
-- copied. Stop Scrolling: every page is served the home page's shell and
-- banner. Each page keeps its own row for whether, and where, it shows.
-- --------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION cms.shared_section_id(p_section_id BIGINT)
RETURNS BIGINT
LANGUAGE sql
STABLE
AS $$
  SELECT coalesce(
           (SELECT cms.section_id_for('home', s.section_key)
              FROM cms.page_sections s
             WHERE s.id = p_section_id AND s.section_key = 'app-promo'),
           p_section_id);
$$;

ALTER FUNCTION cms.section_block_json(BIGINT) RENAME TO section_block_json_legacy;

CREATE OR REPLACE FUNCTION cms.section_block_json(p_section_id BIGINT)
RETURNS JSONB
LANGUAGE sql
STABLE
AS $$ SELECT cms.section_block_json_legacy(cms.shared_section_id(p_section_id)); $$;

ALTER FUNCTION cms.tab_items_json(TEXT, BIGINT) RENAME TO tab_items_json_legacy;

CREATE OR REPLACE FUNCTION cms.tab_items_json(p_section_key TEXT, p_tab_id BIGINT)
RETURNS JSONB
LANGUAGE plpgsql
STABLE
AS $$
DECLARE
  v JSONB := cms.tab_items_json_legacy(p_section_key, p_tab_id);
BEGIN
  IF p_section_key = 'offerings' THEN
    v := jsonb_set(v, '{cards}', coalesce((
      SELECT jsonb_agg(e.card || jsonb_build_object('ctaNewTab', c.cta_new_tab) ORDER BY e.position)
        FROM jsonb_array_elements(v -> 'cards') WITH ORDINALITY AS e(card, position)
        JOIN cms.offering_cards c ON c.id = (e.card ->> 'id')::BIGINT
    ), '[]'::jsonb));
  END IF;
  RETURN v;
END;
$$;

CREATE OR REPLACE FUNCTION cms.section_items_json(p_section_id BIGINT, p_section_key TEXT)
RETURNS JSONB
LANGUAGE plpgsql
STABLE
AS $$
DECLARE
  v JSONB := cms.section_items_json_legacy(cms.shared_section_id(p_section_id), p_section_key);
BEGIN
  IF p_section_key = 'bento' THEN
    v := jsonb_set(v, '{cards}', coalesce((
      SELECT jsonb_agg(e.card ORDER BY e.position)
        FROM jsonb_array_elements(v -> 'cards') WITH ORDINALITY AS e(card, position)
       WHERE e.position <= 4
    ), '[]'::jsonb));

  ELSIF p_section_key = 'purpose' THEN
    v := jsonb_set(v, '{cards}', coalesce((
      SELECT jsonb_agg(e.card || jsonb_build_object('ctaNewTab', c.cta_new_tab) ORDER BY e.position)
        FROM jsonb_array_elements(v -> 'cards') WITH ORDINALITY AS e(card, position)
        JOIN cms.purpose_cards c ON c.id = (e.card ->> 'id')::BIGINT
    ), '[]'::jsonb));

  ELSIF p_section_key = 'news' THEN
    SELECT jsonb_build_object('items', coalesce(jsonb_agg(
             jsonb_build_object(
               'id',        n.id,
               'title',     n.title,
               'timestamp', n.published_label,
               'href',      n.href,
               'isLead',    n.position = 1,
               'image',     cms.media_json(n.image_media_id)
             ) ORDER BY n.position
           ), '[]'::jsonb))
      INTO v
      FROM (SELECT i.*, row_number() OVER (ORDER BY i.display_order, i.id) AS position
              FROM cms.news_items i
             WHERE i.section_id = p_section_id AND i.is_active) AS n
     WHERE n.position <= 4;
  END IF;

  IF EXISTS (SELECT 1 FROM cms.content_blocks WHERE section_id = p_section_id)
     OR EXISTS (SELECT 1 FROM cms.content_items WHERE section_id = p_section_id) THEN
    v := v || jsonb_build_object('content', cms.content_json(p_section_id));
  END IF;
  RETURN v;
END;
$$;

-- --------------------------------------------------------------------------
-- Market Pulse and IPOs: not CMS content for now. The website's frontend binds
-- them straight from the CMOTS API. Their tables, rows and routines are left in
-- place; to bring one back, remove its key here and uncomment it in
-- registry.ts. The website decides where on the page those two folds sit.
-- --------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION cms.section_in_cms(p_section_key TEXT)
RETURNS BOOLEAN
LANGUAGE sql
IMMUTABLE
AS $$ SELECT p_section_key NOT IN ('market-pulse', 'ipos'); $$;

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
   WHERE p.slug = btrim(p_page_slug) AND cms.section_in_cms(s.section_key)
   ORDER BY s.display_order, s.id;
$$;

ALTER FUNCTION cms.public_page_payload(TEXT) RENAME TO public_page_payload_all;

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
    FROM (SELECT cms.public_page_payload_all(p_page_slug) AS doc) AS full_page;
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
    FROM cms.page_sections WHERE cms.section_in_cms(section_key)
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
  SELECT 'Research reports', count(*), count(*) FILTER (WHERE NOT is_active)
    FROM cms.research_reports
  UNION ALL
  SELECT 'Lessons', count(*), count(*) FILTER (WHERE NOT is_active) FROM cms.lessons
  UNION ALL
  SELECT 'News stories', count(*), count(*) FILTER (WHERE NOT is_active) FROM cms.news_items
  UNION ALL
  SELECT 'Testimonials', count(*), count(*) FILTER (WHERE NOT is_active) FROM cms.testimonials
  UNION ALL
  SELECT 'Pricing plans', count(*), count(*) FILTER (WHERE NOT is_active) FROM cms.pricing_plans
  UNION ALL
  SELECT 'FAQs', count(*), count(*) FILTER (WHERE NOT is_active) FROM cms.faq_items
  UNION ALL
  SELECT 'Promotional banners', count(*), count(*) FILTER (WHERE NOT is_active)
    FROM cms.promo_banners;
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
