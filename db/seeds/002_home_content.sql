-- ============================================================================
-- 002_home_content.sql — GENERATED. Do not edit by hand.
--
--   node scripts/generate-seed.mjs
--
-- Every string below is read from the marketing site's own source:
--   src/constants/sbi-home.ts, plus the section headings and href rules
-- that live in the components. Regenerating after a copy change keeps the
-- two in step; editing this file by hand does not.
--
-- Re-runnable. Content a fold owns is replaced wholesale rather than merged,
-- so running this again is "put the shipped copy back" — which is what the
-- seed is for. Media rows are upserted by URL instead, because an editor's
-- uploads live in the same table and must survive.
-- ============================================================================

SET search_path = cms, public;

BEGIN;

-- --------------------------------------------------------------------------
-- media — artwork the dashboard can swap; glyphs stay in the components
-- --------------------------------------------------------------------------
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/header/logo-mark.svg'), btrim('logo-mark.svg'), btrim('image/svg+xml'), coalesce('SBI Securities registered mark', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('brand'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/footer/logo-b.svg'), btrim('logo-b.svg'), btrim('image/svg+xml'), coalesce('SBI Securities', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('brand'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/footer/phone.png'), btrim('phone.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('app-promo'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/market-pulse/bull-bear.svg'), btrim('bull-bear.svg'), btrim('image/svg+xml'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('market-pulse'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/bento/margin-scale.png'), btrim('margin-scale.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('bento'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/bento/nri-globe.png'), btrim('nri-globe.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('bento'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/bento/nri-phone.png'), btrim('nri-phone.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('bento'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/bento/support-india.png'), btrim('support-india.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('bento'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/bento/baskets-chart.png'), btrim('baskets-chart.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('bento'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/bento/baskets-phone.png'), btrim('baskets-phone.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('bento'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/offerings/home-loan.svg'), btrim('home-loan.svg'), btrim('image/svg+xml'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('offerings'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/offerings/education-loan.svg'), btrim('education-loan.svg'), btrim('image/svg+xml'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('offerings'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/offerings/car-loan.svg'), btrim('car-loan.svg'), btrim('image/svg+xml'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('offerings'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/offerings/mobile/home-loan.svg'), btrim('home-loan.svg'), btrim('image/svg+xml'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('offerings'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/offerings/mobile/education-loan.svg'), btrim('education-loan.svg'), btrim('image/svg+xml'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('offerings'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/offerings/mobile/car-loan.svg'), btrim('car-loan.svg'), btrim('image/svg+xml'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('offerings'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/offerings/life-insurance.svg'), btrim('life-insurance.svg'), btrim('image/svg+xml'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('offerings'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/offerings/health-insurance.svg'), btrim('health-insurance.svg'), btrim('image/svg+xml'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('offerings'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/offerings/term-insurance.svg'), btrim('term-insurance.svg'), btrim('image/svg+xml'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('offerings'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/purpose/retirement.png'), btrim('retirement.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('purpose'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/purpose/wealth.png'), btrim('wealth.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('purpose'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/purpose/education.png'), btrim('education.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('purpose'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/purpose/home.png'), btrim('home.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('purpose'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/platform/app-panel.png'), btrim('app-panel.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('platform'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/platform/terminal-panel.png'), btrim('terminal-panel.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('platform'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/research/report-1.png'), btrim('report-1.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('research'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/research/report-2.png'), btrim('report-2.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('research'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/research/report-3.png'), btrim('report-3.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('research'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/research/report-4.png'), btrim('report-4.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('research'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/news/lead.png'), btrim('lead.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('news'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/news/item-1.png'), btrim('item-1.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('news'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/news/item-2.png'), btrim('item-2.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('news'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/news/item-3.png'), btrim('item-3.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('news'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/learn/lesson-1.png'), btrim('lesson-1.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('learn'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/learn/lesson-2.png'), btrim('lesson-2.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('learn'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/learn/lesson-3.png'), btrim('lesson-3.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('learn'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/learn/lesson-4.png'), btrim('lesson-4.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('learn'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/pricing/suvidha.png'), btrim('suvidha.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('pricing'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/pricing/prozero.png'), btrim('prozero.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('pricing'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/pricing/women.png'), btrim('women.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('pricing'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;
INSERT INTO cms.media_assets (
    url, file_name, mime_type, alt_text, title, byte_size, width, height, folder, uploaded_by
  )
  VALUES (
    btrim('/figma/sticky/thea.png'), btrim('thea.png'), btrim('image/png'), coalesce('', ''),
    (NULL)::TEXT, (NULL)::BIGINT, (NULL)::INTEGER, (NULL)::INTEGER, coalesce(nullif(btrim('sticky-nudge'), ''), 'general'),
    (NULL)::BIGINT
  )
  
  
  ON CONFLICT (url) DO UPDATE
     SET file_name = EXCLUDED.file_name,
         mime_type = EXCLUDED.mime_type,
         alt_text  = EXCLUDED.alt_text,
         title     = EXCLUDED.title,
         byte_size = EXCLUDED.byte_size,
         width     = EXCLUDED.width,
         height    = EXCLUDED.height,
         folder    = EXCLUDED.folder;

-- --------------------------------------------------------------------------
-- site settings — BRAND, SEARCH_PLACEHOLDER
-- --------------------------------------------------------------------------
INSERT INTO cms.site_settings (
    id, brand_name, legal_name, address, phone, email, search_placeholder,
    logo_media_id, footer_logo_media_id, connect_label, stocks_heading
  )
  VALUES (
    TRUE, btrim('SBI Securities'), btrim('SBICAP Securities Limited'), coalesce('Marathon Futurex, B-wing, 12th Floor, Lower Parel East, Mumbai – 400013', ''),
    coalesce('022 6854 5555 / 022 4001 4155', ''), coalesce('helpdesk@sbicapsec.com', ''), coalesce('Search for Stocks, F&O, MF and More', ''),
    ((SELECT id FROM cms.media_assets WHERE url = '/figma/header/logo-main.svg'))::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/footer/logo-a.svg'))::BIGINT,
    coalesce((NULL)::TEXT, ''), coalesce((NULL)::TEXT, '')
  )
  ON CONFLICT (id) DO UPDATE
     SET brand_name           = EXCLUDED.brand_name,
         legal_name           = EXCLUDED.legal_name,
         address              = EXCLUDED.address,
         phone                = EXCLUDED.phone,
         email                = EXCLUDED.email,
         search_placeholder   = EXCLUDED.search_placeholder,
         logo_media_id        = EXCLUDED.logo_media_id,
         footer_logo_media_id = EXCLUDED.footer_logo_media_id,
         connect_label        = EXCLUDED.connect_label,
         stocks_heading       = EXCLUDED.stocks_heading;

-- --------------------------------------------------------------------------
-- footer navigation — FOOTER_PRIMARY, FOOTER_SECONDARY, Help & Support
-- --------------------------------------------------------------------------
-- One menu per rendered column, so the five-column band survives a reorder
-- in the dashboard. Group headings are the top-level items; their links are
-- children, which is the nesting navigation_items already supports.

INSERT INTO cms.navigation_menus (menu_key, name, location) VALUES
  ('footer-primary', 'Footer — primary columns', 'footer'),
  ('footer-col-1', 'Footer — column 1', 'footer'),
  ('footer-col-2', 'Footer — column 2', 'footer'),
  ('footer-col-3', 'Footer — column 3', 'footer'),
  ('footer-col-4', 'Footer — column 4', 'footer'),
  ('footer-col-5', 'Footer — column 5', 'footer'),
  ('footer-utility', 'Footer — utility', 'footer')
ON CONFLICT (menu_key) DO UPDATE SET name = EXCLUDED.name, location = EXCLUDED.location;

DELETE FROM cms.navigation_items
 WHERE menu_id IN (SELECT id FROM cms.navigation_menus
                    WHERE menu_key IN ('footer-primary', 'footer-col-1', 'footer-col-2', 'footer-col-3', 'footer-col-4', 'footer-col-5', 'footer-utility'));

DO $seed$
DECLARE
  v_group BIGINT;
BEGIN
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (NULL)::BIGINT, btrim('TRADE & INVEST'), coalesce(nullif(btrim('#'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (NULL)::BIGINT)) RETURNING id INTO v_group;
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('Equity'), coalesce(nullif(btrim('/equity'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('IPO'), coalesce(nullif(btrim('/ipo'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('Derivative'), coalesce(nullif(btrim('/derivative'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('Margin Trading Facility'), coalesce(nullif(btrim('/margin-trading-facility'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('Equity SIP'), coalesce(nullif(btrim('/equity-sip'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('ETF'), coalesce(nullif(btrim('/etf'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('Corporate FDs'), coalesce(nullif(btrim('/corporate-fds'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('54EC Bonds'), coalesce(nullif(btrim('/cgs-bond'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('Mutual Fund'), coalesce(nullif(btrim('/mutual-fund'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('NPS'), coalesce(nullif(btrim('/nps'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (NULL)::BIGINT, btrim('OPEN DEMAT ACCOUNT'), coalesce(nullif(btrim('#'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (NULL)::BIGINT)) RETURNING id INTO v_group;
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('Open Demat Account'), coalesce(nullif(btrim('/open-account'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('NRI Demat Account'), coalesce(nullif(btrim('/nri-demat-account'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('Corporate Demat Account'), coalesce(nullif(btrim('/corporate-demat-account'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim(('Women''s Demat Account')::TEXT), coalesce(nullif(btrim('/women-s-demat-account'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('Brokerage Plans'), coalesce(nullif(btrim('/brokerage-plans'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')), (v_group)::BIGINT, btrim('Account Opening Process'), coalesce(nullif(btrim('/account-opening-process'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-primary')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (NULL)::BIGINT, btrim('CALCULATORS'), coalesce(nullif(btrim('#'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (NULL)::BIGINT)) RETURNING id INTO v_group;
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('MF Returns Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('SIP Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('Lumpsum Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('Step-up SIP Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('SWP Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('FD Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('NPS Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('Home Loan EMI Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('Car Loan EMI Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('CAGR Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('Loan EMI Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('RD Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')), (v_group)::BIGINT, btrim('Retirement Calculator'), coalesce(nullif(btrim('/calculators'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-1')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (NULL)::BIGINT, btrim('MARKETS'), coalesce(nullif(btrim('#'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (NULL)::BIGINT)) RETURNING id INTO v_group;
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (v_group)::BIGINT, btrim('Nifty 50'), coalesce(nullif(btrim('/markets/nifty-50'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (v_group)::BIGINT, btrim('Sensex'), coalesce(nullif(btrim('/markets/sensex'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (v_group)::BIGINT, btrim('Bank Nifty'), coalesce(nullif(btrim('/markets/bank-nifty'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (v_group)::BIGINT, btrim('FinNifty'), coalesce(nullif(btrim('/markets/finnifty'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (v_group)::BIGINT, btrim('Midcap'), coalesce(nullif(btrim('/markets/midcap'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (v_group)::BIGINT, btrim('Smallcap'), coalesce(nullif(btrim('/markets/smallcap'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (v_group)::BIGINT, btrim('Gift Nifty'), coalesce(nullif(btrim('/markets/gift-nifty'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (v_group)::BIGINT, btrim('Global Markets'), coalesce(nullif(btrim('/markets/global-markets'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (NULL)::BIGINT, btrim('LOANS'), coalesce(nullif(btrim('#'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (NULL)::BIGINT)) RETURNING id INTO v_group;
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (v_group)::BIGINT, btrim('Home Loan'), coalesce(nullif(btrim('/loans/home-loan'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (v_group)::BIGINT, btrim('Car Loan'), coalesce(nullif(btrim('/loans/car-loan'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')), (v_group)::BIGINT, btrim('Education Loan'), coalesce(nullif(btrim('/loans/education-loan'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-2')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')), (NULL)::BIGINT, btrim('LEARNING CENTRE'), coalesce(nullif(btrim('#'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')) AND parent_id IS NOT DISTINCT FROM (NULL)::BIGINT)) RETURNING id INTO v_group;
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')), (v_group)::BIGINT, btrim('Investor Awareness Program'), coalesce(nullif(btrim('/investor-awareness-program'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')), (v_group)::BIGINT, btrim('Blogs'), coalesce(nullif(btrim('/blogs'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')), (v_group)::BIGINT, btrim('News'), coalesce(nullif(btrim('/news'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')), (v_group)::BIGINT, btrim('Research Reports'), coalesce(nullif(btrim('/research-reports'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')), (v_group)::BIGINT, btrim('Holiday Calendar'), coalesce(nullif(btrim('/holiday-calendar'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')), (v_group)::BIGINT, btrim('Downloads'), coalesce(nullif(btrim('/downloads'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')), (NULL)::BIGINT, btrim('INSURANCES'), coalesce(nullif(btrim('#'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')) AND parent_id IS NOT DISTINCT FROM (NULL)::BIGINT)) RETURNING id INTO v_group;
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')), (v_group)::BIGINT, btrim('Home Loan'), coalesce(nullif(btrim('/insurance/home-loan'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')), (v_group)::BIGINT, btrim('Car Loan'), coalesce(nullif(btrim('/insurance/car-loan'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')), (v_group)::BIGINT, btrim('Education Loan'), coalesce(nullif(btrim('/insurance/education-loan'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-3')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (NULL)::BIGINT, btrim('SUPPORT & COMPANY'), coalesce(nullif(btrim('#'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (NULL)::BIGINT)) RETURNING id INTO v_group;
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('About us'), coalesce(nullif(btrim('/about'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('Contact us'), coalesce(nullif(btrim('/contact-us'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('Careers'), coalesce(nullif(btrim('/careers'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('In the Media'), coalesce(nullif(btrim('/in-the-media'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('Branch Locator'), coalesce(nullif(btrim('/branch-locator'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('CSR'), coalesce(nullif(btrim('/csr'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('Security tips'), coalesce(nullif(btrim('/security-tips'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('Disclaimer'), coalesce(nullif(btrim('/disclaimer'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('Privacy Policy'), coalesce(nullif(btrim('/privacy-policy'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('Cookies Policy'), coalesce(nullif(btrim('/cookies-policy'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('DND Policy'), coalesce(nullif(btrim('/dnd-policy'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')), (v_group)::BIGINT, btrim('Terms & Conditions'), coalesce(nullif(btrim('/terms-and-conditions'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-4')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (NULL)::BIGINT, btrim('USEFUL LINKS'), coalesce(nullif(btrim('#'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (NULL)::BIGINT)) RETURNING id INTO v_group;
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (v_group)::BIGINT, btrim('Budget 2026'), coalesce(nullif(btrim('/budget-2026'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (v_group)::BIGINT, btrim('SBI Realty'), coalesce(nullif(btrim('/sso-realty'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (v_group)::BIGINT, btrim('Recovery Module'), coalesce(nullif(btrim('/recovery-module'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (v_group)::BIGINT, btrim('Block Online Access'), coalesce(nullif(btrim('/block-online-access'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (v_group)::BIGINT, btrim('Request for Proposal'), coalesce(nullif(btrim('/request-for-proposal'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (v_group)::BIGINT, btrim('Disclosures'), coalesce(nullif(btrim('/disclosures'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (v_group)::BIGINT, btrim('Announcements'), coalesce(nullif(btrim('/announcements'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (v_group)::BIGINT, btrim('Investor Charter'), coalesce(nullif(btrim('/investor-charter'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (v_group)::BIGINT, btrim('Investor Awareness'), coalesce(nullif(btrim('/investor-awareness'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (v_group)::BIGINT, btrim('SCORES'), coalesce(nullif(btrim('/scores'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')), (v_group)::BIGINT, btrim('ODR Portal'), coalesce(nullif(btrim('/odr-portal'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-col-5')) AND parent_id IS NOT DISTINCT FROM (v_group)::BIGINT));
  INSERT INTO cms.navigation_items (menu_id, parent_id, label, href, icon_media_id, opens_in_new_tab, display_order)
VALUES ((SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-utility')), (NULL)::BIGINT, btrim('Help & Support'), coalesce(nullif(btrim('/support'), ''), '#'), (NULL)::BIGINT, coalesce(FALSE, FALSE),
        (SELECT coalesce(max(display_order), 0) + 1 FROM cms.navigation_items
          WHERE menu_id = (SELECT id FROM cms.navigation_menus WHERE menu_key = btrim('footer-utility')) AND parent_id IS NOT DISTINCT FROM (NULL)::BIGINT));
END
$seed$;

-- --------------------------------------------------------------------------
-- section shells — the title / subtitle / CTA every fold shares
-- --------------------------------------------------------------------------

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('market-pulse'))), coalesce('', ''), coalesce('Market Pulse', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('', ''),
    coalesce('', ''), coalesce('', ''),
    (NULL)::INTEGER, (NULL)::INTEGER,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce('#markets', '')), ''), coalesce('All markets', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento'))), coalesce('', ''), coalesce('Explore our world', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('Built for traders and investors', ''),
    coalesce('Services built for traders and investors', ''), coalesce('', ''),
    (NULL)::INTEGER, (NULL)::INTEGER,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce('', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('ipos'))), coalesce('', ''), coalesce('IPOs', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('', ''),
    coalesce('', ''), coalesce('', ''),
    (NULL)::INTEGER, (NULL)::INTEGER,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce('#ipos', '')), ''), coalesce('All IPOs', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('offerings'))), coalesce('', ''), coalesce('Fund It, Protect It', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('Financial solutions for more than just investing', ''),
    coalesce('', ''), coalesce('', ''),
    (NULL)::INTEGER, 5,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce('#offerings', '')), ''), coalesce('All loans and insurance', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('purpose'))), coalesce('', ''), coalesce('Invest with a purpose', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('SBI Securities helps you build a plan and the wealth to match it.', ''),
    coalesce('', ''), coalesce('', ''),
    2, 7,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce('#goals', '')), ''), coalesce('All investment goals', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('platform'))), coalesce('', ''), coalesce('Next-gen Investment Platform', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('Trade, invest, and grow — all in one place.', ''),
    coalesce('', ''), coalesce('', ''),
    1, 7,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce('', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('research'))), coalesce('', ''), coalesce('Analysis you can trust', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('', ''),
    coalesce('', ''), coalesce('', ''),
    2, (NULL)::INTEGER,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce('#research-reports', '')), ''), coalesce('All research reports', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news'))), coalesce('', ''), coalesce('Your Daily Market Digest', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('Stay on top of the markets', ''),
    coalesce('', ''), coalesce('', ''),
    2, (NULL)::INTEGER,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce('#news', '')), ''), coalesce('All market news', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('learn'))), coalesce('', ''), coalesce('Learn before you invest', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('', ''),
    coalesce('', ''), coalesce('', ''),
    2, (NULL)::INTEGER,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce('', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('testimonials'))), coalesce('', ''), coalesce('Testimonials', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('', ''),
    coalesce('', ''), coalesce('', ''),
    (NULL)::INTEGER, (NULL)::INTEGER,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce('', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('pricing'))), coalesce('', ''), coalesce('Pricing Plans', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('', ''),
    coalesce('', ''), coalesce('', ''),
    (NULL)::INTEGER, (NULL)::INTEGER,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce('#pricing', '')), ''), coalesce('All pricing plans', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('faq'))), coalesce('', ''), coalesce('Frequently Asked Questions', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('', ''),
    coalesce('', ''), coalesce('', ''),
    2, (NULL)::INTEGER,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('View All FAQs', ''), coalesce('', ''),
    nullif(btrim(coalesce('#faqs', '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce('', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('app-promo'))), coalesce('', ''), coalesce('Stop Scrolling, Start investing!', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('', ''),
    coalesce('', ''), coalesce('', ''),
    2, (NULL)::INTEGER,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce('', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

INSERT INTO cms.section_blocks (
    section_id, eyebrow, title, title_lines, subtitle, subtitle_mobile, description,
    title_break_after, subtitle_break_after, align, tone,
    cta_label, cta_label_mobile, cta_href, cta_visible,
    secondary_cta_label, secondary_cta_href, secondary_cta_visible,
    arrow_href, arrow_label,
    image_media_id, image_mobile_media_id,
    background_media_id, background_mobile_media_id, background_color
  )
  VALUES (
    (SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('sticky-nudge'))), coalesce('', ''), coalesce('Smart investing starts here', ''),
    coalesce(('{}')::TEXT[], '{}'), coalesce('', ''),
    coalesce('', ''), coalesce('', ''),
    (NULL)::INTEGER, (NULL)::INTEGER,
    coalesce(nullif(btrim('start'), ''), 'start'),
    coalesce(nullif(btrim('light'), ''), 'light'),
    coalesce('', ''), coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, TRUE),
    coalesce('', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(FALSE, FALSE),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce('', ''),
    (NULL)::BIGINT, (NULL)::BIGINT,
    (NULL)::BIGINT, (NULL)::BIGINT,
    coalesce(btrim(''), '')
  )
  ON CONFLICT (section_id) DO UPDATE SET
    eyebrow                    = EXCLUDED.eyebrow,
    title                      = EXCLUDED.title,
    title_lines                = EXCLUDED.title_lines,
    subtitle                   = EXCLUDED.subtitle,
    subtitle_mobile            = EXCLUDED.subtitle_mobile,
    description                = EXCLUDED.description,
    title_break_after          = EXCLUDED.title_break_after,
    subtitle_break_after       = EXCLUDED.subtitle_break_after,
    align                      = EXCLUDED.align,
    tone                       = EXCLUDED.tone,
    cta_label                  = EXCLUDED.cta_label,
    cta_label_mobile           = EXCLUDED.cta_label_mobile,
    cta_href                   = EXCLUDED.cta_href,
    cta_visible                = EXCLUDED.cta_visible,
    secondary_cta_label        = EXCLUDED.secondary_cta_label,
    secondary_cta_href         = EXCLUDED.secondary_cta_href,
    secondary_cta_visible      = EXCLUDED.secondary_cta_visible,
    arrow_href                 = EXCLUDED.arrow_href,
    arrow_label                = EXCLUDED.arrow_label,
    image_media_id             = EXCLUDED.image_media_id,
    image_mobile_media_id      = EXCLUDED.image_mobile_media_id,
    background_media_id        = EXCLUDED.background_media_id,
    background_mobile_media_id = EXCLUDED.background_mobile_media_id,
    background_color           = EXCLUDED.background_color;

-- --------------------------------------------------------------------------
-- market pulse — MARKET_PULSE
-- --------------------------------------------------------------------------
DELETE FROM cms.ticker_items WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('market-pulse'));
INSERT INTO cms.ticker_items (section_id, name, price, change, direction, display_order)
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('market-pulse')))::BIGINT, btrim('NIFTY 50'), coalesce('24,456.90', ''), coalesce('30.00 %', ''),
    coalesce(nullif(btrim('up'), ''), 'up'),
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ticker_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('market-pulse')))::BIGINT))
  );
INSERT INTO cms.ticker_items (section_id, name, price, change, direction, display_order)
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('market-pulse')))::BIGINT, btrim('NIFTY BANK'), coalesce('56,755.60', ''), coalesce('0.58%', ''),
    coalesce(nullif(btrim('down'), ''), 'up'),
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ticker_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('market-pulse')))::BIGINT))
  );
INSERT INTO cms.ticker_items (section_id, name, price, change, direction, display_order)
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('market-pulse')))::BIGINT, btrim('BSE Sensex'), coalesce('24,456.90', ''), coalesce('28.00 %', ''),
    coalesce(nullif(btrim('up'), ''), 'up'),
    coalesce(3,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ticker_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('market-pulse')))::BIGINT))
  );
INSERT INTO cms.ticker_items (section_id, name, price, change, direction, display_order)
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('market-pulse')))::BIGINT, btrim('GIFT NIFTY'), coalesce('56,755.60', ''), coalesce('1.58%', ''),
    coalesce(nullif(btrim('down'), ''), 'up'),
    coalesce(4,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ticker_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('market-pulse')))::BIGINT))
  );

-- --------------------------------------------------------------------------
-- explore our world — BENTO
-- --------------------------------------------------------------------------
-- BENTO.marginTrading.deposit and .buyingPower are not stored: that copy is
-- baked into margin-scale.png and nothing renders the constants (design §9).
DELETE FROM cms.bento_cards WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento'));
DELETE FROM cms.stat_items  WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento'));
INSERT INTO cms.bento_cards (
    section_id, card_key, title_lines, href,
    leverage_upto, leverage_value, leverage_label,
    art_media_id, art_secondary_media_id, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT, btrim('margin-trading'), coalesce((ARRAY['Margin trading at 0%', 'for 23 trading days'])::TEXT[], '{}'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce('Upto', '')), ''),
    nullif(btrim(coalesce('4x', '')), ''),
    nullif(btrim(coalesce('Leverage', '')), ''),
    ((SELECT id FROM cms.media_assets WHERE url = '/figma/bento/margin-scale.png'))::BIGINT, (NULL)::BIGINT,
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.bento_cards WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT))
  );
INSERT INTO cms.bento_cards (
    section_id, card_key, title_lines, href,
    leverage_upto, leverage_value, leverage_label,
    art_media_id, art_secondary_media_id, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT, btrim('nri'), coalesce((ARRAY['NRI Demat Account', 'Investing without', 'boundaries'])::TEXT[], '{}'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    ((SELECT id FROM cms.media_assets WHERE url = '/figma/bento/nri-globe.png'))::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/bento/nri-phone.png'))::BIGINT,
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.bento_cards WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT))
  );
INSERT INTO cms.bento_cards (
    section_id, card_key, title_lines, href,
    leverage_upto, leverage_value, leverage_label,
    art_media_id, art_secondary_media_id, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT, btrim('support'), coalesce((ARRAY['Get instant support', 'In-person or online,', 'your choice'])::TEXT[], '{}'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    ((SELECT id FROM cms.media_assets WHERE url = '/figma/bento/support-india.png'))::BIGINT, (NULL)::BIGINT,
    coalesce(3,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.bento_cards WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT))
  );
INSERT INTO cms.bento_cards (
    section_id, card_key, title_lines, href,
    leverage_upto, leverage_value, leverage_label,
    art_media_id, art_secondary_media_id, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT, btrim('baskets'), coalesce((ARRAY['Introducing research', 'backed MTF Baskets'])::TEXT[], '{}'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    ((SELECT id FROM cms.media_assets WHERE url = '/figma/bento/baskets-chart.png'))::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/bento/baskets-phone.png'))::BIGINT,
    coalesce(4,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.bento_cards WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT))
  );
INSERT INTO cms.stat_items (
    section_id, owner_key, value, label, label_lines, description, icon_media_id, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT, coalesce(nullif(btrim('support'), ''), 'default'),
    btrim('20+'), coalesce('Virtual Branches', ''), coalesce((ARRAY['Virtual', 'Branches'])::TEXT[], '{}'),
    coalesce('', ''), (NULL)::BIGINT,
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.stat_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT))
  );
INSERT INTO cms.stat_items (
    section_id, owner_key, value, label, label_lines, description, icon_media_id, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT, coalesce(nullif(btrim('support'), ''), 'default'),
    btrim('130+'), coalesce('Physical Branches', ''), coalesce((ARRAY['Physical', 'Branches'])::TEXT[], '{}'),
    coalesce('', ''), (NULL)::BIGINT,
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.stat_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('bento')))::BIGINT))
  );

-- --------------------------------------------------------------------------
-- IPOs — IPO_TABS, IPOS
-- --------------------------------------------------------------------------
-- Deleting the tabs cascades to their items, so a rerun cannot leave last
-- run's rows orphaned under a renamed tab.
DELETE FROM cms.section_tabs WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('ipos'));
DO $seed$
DECLARE v_tab BIGINT;
BEGIN
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('ipos')))::BIGINT, btrim('open-ipos'), btrim('Open IPOs'),
    (NULL)::INTEGER, nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    
    
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('ipos')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(3,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(4,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(5,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(6,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('ipos')))::BIGINT, btrim('upcoming-ipos'), btrim('Upcoming IPOs'),
    (NULL)::INTEGER, nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    
    
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('ipos')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(3,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(4,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(5,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(6,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('ipos')))::BIGINT, btrim('listed-ipos'), btrim('Listed IPOs'),
    (NULL)::INTEGER, nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    
    
    coalesce(3,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('ipos')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(3,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(4,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(5,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
  INSERT INTO cms.ipo_items (
    tab_id, name, status, date_range, price_band, issue_size,
    min_investment, min_investment_unit, listing_note, listing_date,
    closing_note, closing_date, apply_label, know_more_label,
    apply_href, know_more_href, display_order
  )
  VALUES (
    (v_tab)::BIGINT, btrim('Metallic Technoforge Ltd.'), coalesce('Open', ''), coalesce('21-26 July 2026', ''),
    coalesce('₹72 - ₹77', ''), coalesce('167cr', ''),
    coalesce('13,800', ''), coalesce('/100 Shares', ''),
    coalesce('This IPO will list on', ''), coalesce('28 July 2026', ''),
    coalesce('Application closes on', ''), coalesce('26 July 2026', ''),
    coalesce(nullif(btrim('Apply'), ''), 'Apply'),
    coalesce(nullif(btrim('Know More'), ''), 'Know More'),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    coalesce(6,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.ipo_items WHERE tab_id = (v_tab)::BIGINT))
  );
END
$seed$;

-- --------------------------------------------------------------------------
-- fund it, protect it — OFFERINGS_TABS, LOANS, INSURANCE
-- --------------------------------------------------------------------------
DELETE FROM cms.section_tabs WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('offerings'));
DO $seed$
DECLARE v_tab BIGINT;
BEGIN
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('offerings')))::BIGINT, btrim('loans'), btrim('Loans'),
    (NULL)::INTEGER, nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    
    
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('offerings')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.offering_cards (
    tab_id, slug, title, lede, highlight_lead, highlight,
    cta_label, cta_label_mobile, cta_href, mobile_order,
    art_media_id, art_mobile_media_id, display_order, cta_new_tab
  )
  VALUES (
    (v_tab)::BIGINT, btrim('home-loan'), btrim('Home Loan'), coalesce('Turn your dream home into reality.', ''),
    coalesce('Interest starts from ', ''), coalesce('7.25% p.a.', ''),
    coalesce('Get Started', ''), coalesce('Explore', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(2, 0),
    ((SELECT id FROM cms.media_assets WHERE url = '/figma/offerings/home-loan.svg'))::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/offerings/mobile/home-loan.svg'))::BIGINT,
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.offering_cards WHERE tab_id = (v_tab)::BIGINT)),
    coalesce(FALSE, FALSE)
  );
  INSERT INTO cms.offering_cards (
    tab_id, slug, title, lede, highlight_lead, highlight,
    cta_label, cta_label_mobile, cta_href, mobile_order,
    art_media_id, art_mobile_media_id, display_order, cta_new_tab
  )
  VALUES (
    (v_tab)::BIGINT, btrim('education-loan'), btrim('Education Loan'), coalesce(('Because your ambitions shouldn''t wait.')::TEXT, ''),
    coalesce('Study in ', ''), coalesce('India and abroad.', ''),
    coalesce('Get Started', ''), coalesce('Explore', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(1, 0),
    ((SELECT id FROM cms.media_assets WHERE url = '/figma/offerings/education-loan.svg'))::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/offerings/mobile/education-loan.svg'))::BIGINT,
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.offering_cards WHERE tab_id = (v_tab)::BIGINT)),
    coalesce(FALSE, FALSE)
  );
  INSERT INTO cms.offering_cards (
    tab_id, slug, title, lede, highlight_lead, highlight,
    cta_label, cta_label_mobile, cta_href, mobile_order,
    art_media_id, art_mobile_media_id, display_order, cta_new_tab
  )
  VALUES (
    (v_tab)::BIGINT, btrim('car-loan'), btrim('Car Loan'), coalesce('Drive home your dream car.', ''),
    coalesce('Up to ', ''), coalesce('100% financing.', ''),
    coalesce('Get Started', ''), coalesce('Explore', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(3, 0),
    ((SELECT id FROM cms.media_assets WHERE url = '/figma/offerings/car-loan.svg'))::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/offerings/mobile/car-loan.svg'))::BIGINT,
    coalesce(3,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.offering_cards WHERE tab_id = (v_tab)::BIGINT)),
    coalesce(FALSE, FALSE)
  );
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('offerings')))::BIGINT, btrim('insurance'), btrim('Insurance'),
    (NULL)::INTEGER, nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    
    
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('offerings')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.offering_cards (
    tab_id, slug, title, lede, highlight_lead, highlight,
    cta_label, cta_label_mobile, cta_href, mobile_order,
    art_media_id, art_mobile_media_id, display_order, cta_new_tab
  )
  VALUES (
    (v_tab)::BIGINT, btrim('life-insurance'), btrim('Life Insurance'), coalesce('Protect what matters most.', ''),
    coalesce('', ''), coalesce(('Cover your family''s future.')::TEXT, ''),
    coalesce('Get Started', ''), coalesce('Explore', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(1, 0),
    ((SELECT id FROM cms.media_assets WHERE url = '/figma/offerings/life-insurance.svg'))::BIGINT, (NULL)::BIGINT,
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.offering_cards WHERE tab_id = (v_tab)::BIGINT)),
    coalesce(FALSE, FALSE)
  );
  INSERT INTO cms.offering_cards (
    tab_id, slug, title, lede, highlight_lead, highlight,
    cta_label, cta_label_mobile, cta_href, mobile_order,
    art_media_id, art_mobile_media_id, display_order, cta_new_tab
  )
  VALUES (
    (v_tab)::BIGINT, btrim('health-insurance'), btrim('Health Insurance'), coalesce('Care without the cost worry.', ''),
    coalesce('', ''), coalesce('Cashless hospital network.', ''),
    coalesce('Get Started', ''), coalesce('Explore', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(2, 0),
    ((SELECT id FROM cms.media_assets WHERE url = '/figma/offerings/health-insurance.svg'))::BIGINT, (NULL)::BIGINT,
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.offering_cards WHERE tab_id = (v_tab)::BIGINT)),
    coalesce(FALSE, FALSE)
  );
  INSERT INTO cms.offering_cards (
    tab_id, slug, title, lede, highlight_lead, highlight,
    cta_label, cta_label_mobile, cta_href, mobile_order,
    art_media_id, art_mobile_media_id, display_order, cta_new_tab
  )
  VALUES (
    (v_tab)::BIGINT, btrim('term-insurance'), btrim('Term Insurance'), coalesce('High cover, low premium.', ''),
    coalesce('', ''), coalesce('Secure them for the long run.', ''),
    coalesce('Get Started', ''), coalesce('Explore', ''),
    nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(3, 0),
    ((SELECT id FROM cms.media_assets WHERE url = '/figma/offerings/term-insurance.svg'))::BIGINT, (NULL)::BIGINT,
    coalesce(3,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.offering_cards WHERE tab_id = (v_tab)::BIGINT)),
    coalesce(FALSE, FALSE)
  );
END
$seed$;

-- --------------------------------------------------------------------------
-- invest with a purpose — PURPOSE
-- --------------------------------------------------------------------------
-- Artwork is derived from the slug today (`/figma/purpose/${slug}.png`).
-- Each card gets an explicit reference instead, so an editor can swap one
-- image without renaming a file. The files pointed at are the same ones.
DELETE FROM cms.purpose_cards WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('purpose'));
DO $seed$
DECLARE v_card BIGINT;
BEGIN
  INSERT INTO cms.purpose_cards (section_id, slug, title, lede, cta_label, cta_href, art_media_id, display_order, cta_new_tab)
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('purpose')))::BIGINT, btrim('retirement'), btrim('Retirement planning'), coalesce('Start early, retire rich.', ''),
    coalesce('Plan My Retirement', ''), nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/purpose/retirement.png'))::BIGINT,
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.purpose_cards WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('purpose')))::BIGINT)),
    coalesce(FALSE, FALSE)
  ) RETURNING id INTO v_card;
  INSERT INTO cms.purpose_card_points (card_id, text, display_order)
  VALUES ((v_card)::BIGINT, btrim('Systematic retirement investment plans'),
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.purpose_card_points WHERE card_id = (v_card)::BIGINT)));
  INSERT INTO cms.purpose_card_points (card_id, text, display_order)
  VALUES ((v_card)::BIGINT, btrim('Tax-efficient wealth accumulation'),
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.purpose_card_points WHERE card_id = (v_card)::BIGINT)));
  INSERT INTO cms.purpose_cards (section_id, slug, title, lede, cta_label, cta_href, art_media_id, display_order, cta_new_tab)
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('purpose')))::BIGINT, btrim('wealth'), btrim('Wealth creation'), coalesce('Grow your money with a disciplined strategy', ''),
    coalesce('Explore Strategy', ''), nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/purpose/wealth.png'))::BIGINT,
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.purpose_cards WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('purpose')))::BIGINT)),
    coalesce(FALSE, FALSE)
  ) RETURNING id INTO v_card;
  INSERT INTO cms.purpose_card_points (card_id, text, display_order)
  VALUES ((v_card)::BIGINT, btrim('Equity, mutual funds, and more'),
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.purpose_card_points WHERE card_id = (v_card)::BIGINT)));
  INSERT INTO cms.purpose_card_points (card_id, text, display_order)
  VALUES ((v_card)::BIGINT, btrim('Expert-curated portfolios'),
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.purpose_card_points WHERE card_id = (v_card)::BIGINT)));
  INSERT INTO cms.purpose_cards (section_id, slug, title, lede, cta_label, cta_href, art_media_id, display_order, cta_new_tab)
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('purpose')))::BIGINT, btrim('education'), btrim('Fund your education'), coalesce('Give your child the best education', ''),
    coalesce('Start SIP', ''), nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/purpose/education.png'))::BIGINT,
    coalesce(3,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.purpose_cards WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('purpose')))::BIGINT)),
    coalesce(FALSE, FALSE)
  ) RETURNING id INTO v_card;
  INSERT INTO cms.purpose_card_points (card_id, text, display_order)
  VALUES ((v_card)::BIGINT, btrim('Start a SIP as low as ₹500/month'),
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.purpose_card_points WHERE card_id = (v_card)::BIGINT)));
  INSERT INTO cms.purpose_card_points (card_id, text, display_order)
  VALUES ((v_card)::BIGINT, btrim('Goal-based investment tracker'),
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.purpose_card_points WHERE card_id = (v_card)::BIGINT)));
  INSERT INTO cms.purpose_cards (section_id, slug, title, lede, cta_label, cta_href, art_media_id, display_order, cta_new_tab)
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('purpose')))::BIGINT, btrim('home'), btrim('Buy a home'), coalesce('Your dream home is closer than you think', ''),
    coalesce('Get Started', ''), nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/purpose/home.png'))::BIGINT,
    coalesce(4,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.purpose_cards WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('purpose')))::BIGINT)),
    coalesce(FALSE, FALSE)
  ) RETURNING id INTO v_card;
  INSERT INTO cms.purpose_card_points (card_id, text, display_order)
  VALUES ((v_card)::BIGINT, btrim('Tailored savings and investment mix'),
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.purpose_card_points WHERE card_id = (v_card)::BIGINT)));
  INSERT INTO cms.purpose_card_points (card_id, text, display_order)
  VALUES ((v_card)::BIGINT, btrim('Home loan guidance included'),
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.purpose_card_points WHERE card_id = (v_card)::BIGINT)));
END
$seed$;

-- --------------------------------------------------------------------------
-- next-gen platform — PLATFORM, PLATFORM_TABS, PLATFORM_PANEL_TRANSITION
-- --------------------------------------------------------------------------
-- The per-tab Smart Animate timing is stored on the tab, because it differs
-- between the two and is read off the Figma reactions, not chosen here.
DELETE FROM cms.section_tabs WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('platform'));
DO $seed$
DECLARE v_tab BIGINT;
BEGIN
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('platform')))::BIGINT, btrim('mobile-application'), btrim('Mobile Application'),
    1022, nullif(btrim(coalesce('cubic-bezier(0.25, 0.9, 0.35, 1)', '')), ''),
    
    
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('platform')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.platform_steps (tab_id, title, body, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Real-time position tracking'), coalesce('Monitor open positions, live P&L, price movements, quantities, and order status in real time, all from one unified view.', ''),
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.platform_steps WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.platform_steps (tab_id, title, body, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Instant UPI funding'), coalesce('Add funds instantly through UPI and get your trading account ready to place orders without waiting for manual processing.', ''),
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.platform_steps WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.platform_steps (tab_id, title, body, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Research calls'), coalesce('Get expert market insights and actionable stock recommendations to support smarter trading decisions.', ''),
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.platform_steps WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.platform_panels (tab_id, media_id, step_index, display_order)
  VALUES ((v_tab)::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/platform/app-panel.png'))::BIGINT, coalesce(0, 0),
          coalesce(1, coalesce(0, 0) + 1))
  ON CONFLICT (tab_id, step_index) DO UPDATE
     SET media_id = EXCLUDED.media_id, display_order = EXCLUDED.display_order;
  INSERT INTO cms.platform_panels (tab_id, media_id, step_index, display_order)
  VALUES ((v_tab)::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/platform/app-panel.png'))::BIGINT, coalesce(1, 0),
          coalesce(2, coalesce(1, 0) + 1))
  ON CONFLICT (tab_id, step_index) DO UPDATE
     SET media_id = EXCLUDED.media_id, display_order = EXCLUDED.display_order;
  INSERT INTO cms.platform_panels (tab_id, media_id, step_index, display_order)
  VALUES ((v_tab)::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/platform/app-panel.png'))::BIGINT, coalesce(2, 0),
          coalesce(3, coalesce(2, 0) + 1))
  ON CONFLICT (tab_id, step_index) DO UPDATE
     SET media_id = EXCLUDED.media_id, display_order = EXCLUDED.display_order;
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('platform')))::BIGINT, btrim('trading-terminal'), btrim('Trading terminal'),
    128, nullif(btrim(coalesce('cubic-bezier(0.25, 0.9, 0.35, 1)', '')), ''),
    
    
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('platform')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.platform_steps (tab_id, title, body, display_order)
  VALUES ((v_tab)::BIGINT, btrim('4x E-Margin'), coalesce('Trade with up to 4x margin on eligible stocks, giving you greater buying power and flexibility with less upfront capital.', ''),
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.platform_steps WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.platform_steps (tab_id, title, body, display_order)
  VALUES ((v_tab)::BIGINT, btrim('After Market Orders'), coalesce('Place buy or sell orders outside regular market hours and have them queued for execution when the market opens.', ''),
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.platform_steps WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.platform_steps (tab_id, title, body, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Screeners'), coalesce('Find the right stocks faster with powerful filters and custom criteria to identify opportunities based on your trading strategy.', ''),
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.platform_steps WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.platform_panels (tab_id, media_id, step_index, display_order)
  VALUES ((v_tab)::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/platform/terminal-panel.png'))::BIGINT, coalesce(0, 0),
          coalesce(1, coalesce(0, 0) + 1))
  ON CONFLICT (tab_id, step_index) DO UPDATE
     SET media_id = EXCLUDED.media_id, display_order = EXCLUDED.display_order;
  INSERT INTO cms.platform_panels (tab_id, media_id, step_index, display_order)
  VALUES ((v_tab)::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/platform/terminal-panel.png'))::BIGINT, coalesce(1, 0),
          coalesce(2, coalesce(1, 0) + 1))
  ON CONFLICT (tab_id, step_index) DO UPDATE
     SET media_id = EXCLUDED.media_id, display_order = EXCLUDED.display_order;
  INSERT INTO cms.platform_panels (tab_id, media_id, step_index, display_order)
  VALUES ((v_tab)::BIGINT, ((SELECT id FROM cms.media_assets WHERE url = '/figma/platform/terminal-panel.png'))::BIGINT, coalesce(2, 0),
          coalesce(3, coalesce(2, 0) + 1))
  ON CONFLICT (tab_id, step_index) DO UPDATE
     SET media_id = EXCLUDED.media_id, display_order = EXCLUDED.display_order;
END
$seed$;

-- --------------------------------------------------------------------------
-- analysis you can trust — RESEARCH_TABS, RESEARCH
-- --------------------------------------------------------------------------
-- Cover art is picked by index today (`report-${i + 1}.png`); stored per row
-- here for the same reason as the purpose cards.
DELETE FROM cms.section_tabs WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('research'));
DO $seed$
DECLARE v_tab BIGINT;
BEGIN
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('research')))::BIGINT, btrim('fundamental-research'), btrim('Fundamental Research'),
    (NULL)::INTEGER, nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    
    
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('research')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.research_reports (tab_id, title, kind, published_on, href, cover_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('SSL Morning Update'), coalesce('Morning Report', ''),
          coalesce(('2026-07-28')::DATE, (now() AT TIME ZONE 'Asia/Kolkata')::DATE),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/research/report-1.png'))::BIGINT,
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.research_reports WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.research_reports (tab_id, title, kind, published_on, href, cover_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Macro Trends Monthly Economic Report'), coalesce('Monthly Report', ''),
          coalesce(('2026-07-26')::DATE, (now() AT TIME ZONE 'Asia/Kolkata')::DATE),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/research/report-2.png'))::BIGINT,
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.research_reports WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.research_reports (tab_id, title, kind, published_on, href, cover_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Thematic Report - Rockstars of 4QFY26 Result'), coalesce('Thematic Report', ''),
          coalesce(('2026-07-17')::DATE, (now() AT TIME ZONE 'Asia/Kolkata')::DATE),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/research/report-3.png'))::BIGINT,
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.research_reports WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.research_reports (tab_id, title, kind, published_on, href, cover_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('SBI Securities Weekly Wrap'), coalesce('Weekly Report', ''),
          coalesce(('2026-07-10')::DATE, (now() AT TIME ZONE 'Asia/Kolkata')::DATE),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/research/report-4.png'))::BIGINT,
          coalesce(4,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.research_reports WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('research')))::BIGINT, btrim('technical-research'), btrim('Technical Research'),
    (NULL)::INTEGER, nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    
    
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('research')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.research_reports (tab_id, title, kind, published_on, href, cover_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('SSL Morning Update'), coalesce('Morning Report', ''),
          coalesce(('2026-07-28')::DATE, (now() AT TIME ZONE 'Asia/Kolkata')::DATE),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/research/report-1.png'))::BIGINT,
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.research_reports WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.research_reports (tab_id, title, kind, published_on, href, cover_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Macro Trends Monthly Economic Report'), coalesce('Monthly Report', ''),
          coalesce(('2026-07-26')::DATE, (now() AT TIME ZONE 'Asia/Kolkata')::DATE),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/research/report-2.png'))::BIGINT,
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.research_reports WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.research_reports (tab_id, title, kind, published_on, href, cover_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Thematic Report - Rockstars of 4QFY26 Result'), coalesce('Thematic Report', ''),
          coalesce(('2026-07-17')::DATE, (now() AT TIME ZONE 'Asia/Kolkata')::DATE),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/research/report-3.png'))::BIGINT,
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.research_reports WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.research_reports (tab_id, title, kind, published_on, href, cover_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('SBI Securities Weekly Wrap'), coalesce('Weekly Report', ''),
          coalesce(('2026-07-10')::DATE, (now() AT TIME ZONE 'Asia/Kolkata')::DATE),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/research/report-4.png'))::BIGINT,
          coalesce(4,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.research_reports WHERE tab_id = (v_tab)::BIGINT)));
END
$seed$;

-- --------------------------------------------------------------------------
-- your daily market digest — NEWS
-- --------------------------------------------------------------------------
DELETE FROM cms.news_items WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news'));
UPDATE cms.news_items SET is_lead = FALSE WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT AND is_lead AND coalesce(TRUE, FALSE);
INSERT INTO cms.news_items (section_id, title, published_label, href, is_lead, image_media_id, display_order)
VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT, btrim('Eternal Q1 Net Profit Jumps Nearly Four-Fold to Rs 92 Cr'), coalesce('Jul 29, 2026 06:45 PM IST', ''), nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(TRUE, FALSE), ((SELECT id FROM cms.media_assets WHERE url = '/figma/news/lead.png'))::BIGINT,
        coalesce(1, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.news_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT)));
UPDATE cms.news_items SET is_lead = FALSE WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT AND is_lead AND coalesce(FALSE, FALSE);
INSERT INTO cms.news_items (section_id, title, published_label, href, is_lead, image_media_id, display_order)
VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT, btrim('RBI Announces Rs 20,000 Crore Government Securities Buyback on July 28'), coalesce('Jul 28 2026 06:45 PM IST', ''), nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(FALSE, FALSE), ((SELECT id FROM cms.media_assets WHERE url = '/figma/news/item-1.png'))::BIGINT,
        coalesce(2, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.news_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT)));
UPDATE cms.news_items SET is_lead = FALSE WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT AND is_lead AND coalesce(FALSE, FALSE);
INSERT INTO cms.news_items (section_id, title, published_label, href, is_lead, image_media_id, display_order)
VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT, btrim('INR vs USD Rate, July 24, 2026: Rupee Rises 22 Paise to 96.51 Against US Dollar in Early Trade'), coalesce('Jul 24, 2026 06:45 PM IST', ''), nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(FALSE, FALSE), ((SELECT id FROM cms.media_assets WHERE url = '/figma/news/item-2.png'))::BIGINT,
        coalesce(3, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.news_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT)));
UPDATE cms.news_items SET is_lead = FALSE WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT AND is_lead AND coalesce(FALSE, FALSE);
INSERT INTO cms.news_items (section_id, title, published_label, href, is_lead, image_media_id, display_order)
VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT, btrim('Nasdaq Slips 0.22% to 25,781.58 as Oil Surges Past $94 and Big Tech Earnings Loom; Dow Defies Weakness with 0.40% Gain'), coalesce('Jul 22, 2026 06:45 PM IST', ''), nullif(btrim(coalesce((NULL)::TEXT, '')), ''), coalesce(FALSE, FALSE), ((SELECT id FROM cms.media_assets WHERE url = '/figma/news/item-3.png'))::BIGINT,
        coalesce(4, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.news_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('news')))::BIGINT)));

-- --------------------------------------------------------------------------
-- learn before you invest — LEARN_TABS, LESSONS
-- --------------------------------------------------------------------------
-- Thumbnails cycle through four files today (`lesson-${(i % 4) + 1}.png`).
DELETE FROM cms.section_tabs WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('learn'));
DO $seed$
DECLARE v_tab BIGINT;
BEGIN
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('learn')))::BIGINT, btrim('first-time-investors'), btrim('First time investors'),
    (NULL)::INTEGER, nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    
    
    coalesce(1,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('learn')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim(('Why our brain sees patterns that don''t exist')::TEXT), coalesce('12:45', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-1.png'))::BIGINT,
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Why stories influence investors more than numbers'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-2.png'))::BIGINT,
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('You thought you had figured the market out.'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-3.png'))::BIGINT,
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Free advice is the most expensive advice'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-4.png'))::BIGINT,
          coalesce(4,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim(('Why our brain sees patterns that don''t exist')::TEXT), coalesce('12:45', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-1.png'))::BIGINT,
          coalesce(5,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Why stories influence investors more than numbers'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-2.png'))::BIGINT,
          coalesce(6,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('learn')))::BIGINT, btrim('active-traders'), btrim('Active Traders'),
    (NULL)::INTEGER, nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    
    
    coalesce(2,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('learn')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim(('Why our brain sees patterns that don''t exist')::TEXT), coalesce('12:45', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-1.png'))::BIGINT,
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Why stories influence investors more than numbers'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-2.png'))::BIGINT,
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('You thought you had figured the market out.'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-3.png'))::BIGINT,
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Free advice is the most expensive advice'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-4.png'))::BIGINT,
          coalesce(4,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim(('Why our brain sees patterns that don''t exist')::TEXT), coalesce('12:45', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-1.png'))::BIGINT,
          coalesce(5,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Why stories influence investors more than numbers'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-2.png'))::BIGINT,
          coalesce(6,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('learn')))::BIGINT, btrim('global-investors'), btrim('Global Investors'),
    (NULL)::INTEGER, nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    
    
    coalesce(3,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('learn')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim(('Why our brain sees patterns that don''t exist')::TEXT), coalesce('12:45', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-1.png'))::BIGINT,
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Why stories influence investors more than numbers'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-2.png'))::BIGINT,
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('You thought you had figured the market out.'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-3.png'))::BIGINT,
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Free advice is the most expensive advice'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-4.png'))::BIGINT,
          coalesce(4,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim(('Why our brain sees patterns that don''t exist')::TEXT), coalesce('12:45', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-1.png'))::BIGINT,
          coalesce(5,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Why stories influence investors more than numbers'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-2.png'))::BIGINT,
          coalesce(6,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.section_tabs (
    section_id, tab_key, label, transition_duration_ms, transition_easing, display_order
  )
  VALUES (
    ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('learn')))::BIGINT, btrim('women-investors'), btrim('Women Investors'),
    (NULL)::INTEGER, nullif(btrim(coalesce((NULL)::TEXT, '')), ''),
    
    
    coalesce(4,
             (SELECT coalesce(max(display_order), 0) + 1
                FROM cms.section_tabs WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('learn')))::BIGINT))
  ) RETURNING id INTO v_tab;
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim(('Why our brain sees patterns that don''t exist')::TEXT), coalesce('12:45', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-1.png'))::BIGINT,
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Why stories influence investors more than numbers'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-2.png'))::BIGINT,
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('You thought you had figured the market out.'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-3.png'))::BIGINT,
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Free advice is the most expensive advice'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-4.png'))::BIGINT,
          coalesce(4,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim(('Why our brain sees patterns that don''t exist')::TEXT), coalesce('12:45', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-1.png'))::BIGINT,
          coalesce(5,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
  INSERT INTO cms.lessons (tab_id, title, duration, published_on, href, thumbnail_media_id, display_order)
  VALUES ((v_tab)::BIGINT, btrim('Why stories influence investors more than numbers'), coalesce('12:28', ''), ('2025-07-02')::DATE,
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/learn/lesson-2.png'))::BIGINT,
          coalesce(6,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.lessons WHERE tab_id = (v_tab)::BIGINT)));
END
$seed$;

-- --------------------------------------------------------------------------
-- testimonials — TESTIMONIALS
-- --------------------------------------------------------------------------
-- No avatar column: the card renders quote and author only (design §9).
DELETE FROM cms.testimonials WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('testimonials'));
INSERT INTO cms.testimonials (section_id, quote, author, display_order)
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('testimonials')))::BIGINT, btrim('I would like to thank the SBI Securities team for the awesome trading platform and easy-to-read reports. Their regular research inputs help in making diligent and timely calls for my investments. Well done😊'), coalesce('Vishal', ''),
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.testimonials WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('testimonials')))::BIGINT)));
INSERT INTO cms.testimonials (section_id, quote, author, display_order)
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('testimonials')))::BIGINT, btrim('The research calls have been consistently useful and the app is quick even on a busy market day. Order execution has never let me down.'), coalesce('Anita', ''),
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.testimonials WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('testimonials')))::BIGINT)));
INSERT INTO cms.testimonials (section_id, quote, author, display_order)
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('testimonials')))::BIGINT, btrim('Opening the demat account took minutes and the support team walked me through my first trade patiently. Exactly what a first-time investor needs.'), coalesce('Rahul', ''),
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.testimonials WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('testimonials')))::BIGINT)));
INSERT INTO cms.testimonials (section_id, quote, author, display_order)
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('testimonials')))::BIGINT, btrim('Brokerage is transparent and the margin facility is genuinely useful. Being backed by SBI gives me the confidence to invest more.'), coalesce('Meera', ''),
          coalesce(4,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.testimonials WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('testimonials')))::BIGINT)));

-- --------------------------------------------------------------------------
-- pricing — PLANS
-- --------------------------------------------------------------------------
DELETE FROM cms.pricing_plans WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('pricing'));
DO $seed$
DECLARE v_plan BIGINT;
BEGIN
  INSERT INTO cms.pricing_plans (section_id, name, price, price_note, accent, cta_label, cta_href, icon_media_id, display_order)
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('pricing')))::BIGINT, btrim('SUVIDHA'), coalesce('₹0', ''), coalesce('', ''),
          coalesce(nullif(btrim('suvidha'), ''), 'suvidha'), coalesce('', ''),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/pricing/suvidha.png'))::BIGINT,
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plans WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('pricing')))::BIGINT))) RETURNING id INTO v_plan;
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('Free Account Opening'),
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('0.50% Delivery of the Order Value'),
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('0.50% E-margin'),
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('₹20 per order on Intraday'),
          coalesce(4,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
  INSERT INTO cms.pricing_plans (section_id, name, price, price_note, accent, cta_label, cta_href, icon_media_id, display_order)
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('pricing')))::BIGINT, btrim('PRO ZERO'), coalesce('₹99', ''), coalesce('+ GST', ''),
          coalesce(nullif(btrim('prozero'), ''), 'suvidha'), coalesce('', ''),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/pricing/prozero.png'))::BIGINT,
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plans WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('pricing')))::BIGINT))) RETURNING id INTO v_plan;
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('Free Intraday Brokerage'),
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('0.20% Delivery of the Order Value'),
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('0.40% E-margin'),
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('₹20 per order on Intraday'),
          coalesce(4,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
  INSERT INTO cms.pricing_plans (section_id, name, price, price_note, accent, cta_label, cta_href, icon_media_id, display_order)
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('pricing')))::BIGINT, btrim('Women Plan'), coalesce('₹0', ''), coalesce('', ''),
          coalesce(nullif(btrim('women'), ''), 'suvidha'), coalesce('', ''),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''), ((SELECT id FROM cms.media_assets WHERE url = '/figma/pricing/women.png'))::BIGINT,
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plans WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('pricing')))::BIGINT))) RETURNING id INTO v_plan;
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('Free AOC, Exclusive plan for women'),
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('0.20% Delivery of the Order Value'),
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('0.50% E-margin'),
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
  INSERT INTO cms.pricing_plan_features (plan_id, text, display_order)
  VALUES ((v_plan)::BIGINT, btrim('FREE ETF'),
          coalesce(4,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.pricing_plan_features WHERE plan_id = (v_plan)::BIGINT)));
END
$seed$;

-- --------------------------------------------------------------------------
-- FAQ — FAQS
-- --------------------------------------------------------------------------
DELETE FROM cms.faq_items WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('faq'));
INSERT INTO cms.faq_items (section_id, question, answer, display_order)
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('faq')))::BIGINT, btrim('Why should I choose SBI Securities over other trading platforms?'), coalesce('Beyond the trust of the SBI name, the platform is built for a seamless trading experience a user-friendly app, real-time watchlists, fast order execution, margin and brokerage transparency, and dedicated research and advisory support. It combines the reliability of a legacy institution with the convenience of a modern digital trading platform.', ''),
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.faq_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('faq')))::BIGINT)));
INSERT INTO cms.faq_items (section_id, question, answer, display_order)
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('faq')))::BIGINT, btrim('Is my money and data safe with SBI Securities?'), coalesce('Your funds stay in your own bank account and your securities in your own demat account. The platform is SEBI regulated and every session runs over bank-grade encryption.', ''),
          coalesce(2,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.faq_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('faq')))::BIGINT)));
INSERT INTO cms.faq_items (section_id, question, answer, display_order)
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('faq')))::BIGINT, btrim('What can I invest in through SBI Securities?'), coalesce('Equity, IPOs, derivatives, ETFs, mutual funds, equity SIPs, corporate FDs, 54EC bonds and NPS — all from a single demat account.', ''),
          coalesce(3,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.faq_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('faq')))::BIGINT)));
INSERT INTO cms.faq_items (section_id, question, answer, display_order)
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('faq')))::BIGINT, btrim('Does SBI Securities offer flexible brokerage plans?'), coalesce('Yes. Choose SUVIDHA for zero account opening, PRO ZERO for free intraday brokerage at ₹99 + GST, or the Women Plan for a free account with exclusive pricing.', ''),
          coalesce(4,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.faq_items WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('faq')))::BIGINT)));

-- --------------------------------------------------------------------------
-- app download promo — FOOTER_CTA
-- --------------------------------------------------------------------------
-- The banner IS the card's content, and both window bounds are null, so the
-- fold renders exactly what it renders today while scheduling a replacement
-- becomes possible without a code change (design §8.3).
DELETE FROM cms.promo_banners WHERE section_id = (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('app-promo'));
INSERT INTO cms.promo_banners (
    section_id, title, description, cta_label, cta_href,
    image_media_id, image_mobile_media_id, starts_at, ends_at, display_order
  )
  VALUES (((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('app-promo')))::BIGINT, btrim('Stop Scrolling, Start investing!'), coalesce('Watch your money grow. Download the app now and start taking control of your money today.', ''),
          coalesce('Download Now', ''), nullif(btrim(coalesce('/download-app', '')), ''),
          ((SELECT id FROM cms.media_assets WHERE url = '/figma/footer/phone.png'))::BIGINT, (NULL)::BIGINT, (NULL)::TIMESTAMPTZ, (NULL)::TIMESTAMPTZ,
          coalesce(1,
                   (SELECT coalesce(max(display_order), 0) + 1
                      FROM cms.promo_banners WHERE section_id = ((SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('app-promo')))::BIGINT)));

-- --------------------------------------------------------------------------
-- sticky nudge — STICKY_NUDGE
-- --------------------------------------------------------------------------
INSERT INTO cms.sticky_nudge (section_id, title, mobile_placeholder, name_placeholder, cta_label, cta_href)
  VALUES ((SELECT (SELECT s.id FROM cms.page_sections s JOIN cms.pages p ON p.id = s.page_id WHERE p.slug = btrim('home') AND s.section_key = btrim('sticky-nudge'))), coalesce('Smart investing starts here', ''), coalesce('Enter your mobile number', ''),
          coalesce('Enter your full name', ''), coalesce('Get Started', ''),
          nullif(btrim(coalesce((NULL)::TEXT, '')), ''))
  ON CONFLICT (section_id) DO UPDATE SET
    title              = EXCLUDED.title,
    mobile_placeholder = EXCLUDED.mobile_placeholder,
    name_placeholder   = EXCLUDED.name_placeholder,
    cta_label          = EXCLUDED.cta_label,
    cta_href           = EXCLUDED.cta_href;

-- --------------------------------------------------------------------------
-- footer legal, stock index, keyword chips — FOOTER_LEGAL, STOCK_*
-- --------------------------------------------------------------------------
DELETE FROM cms.legal_content;
INSERT INTO cms.legal_content (content_key, name, body, display_order)
  VALUES (btrim('registration-1'), btrim('Registration line 1'), coalesce('AMFI Registered Mutual Fund Distributor', ''),
          coalesce(1, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.legal_content)))
  ON CONFLICT (content_key) DO UPDATE
     SET name = EXCLUDED.name, body = EXCLUDED.body, display_order = EXCLUDED.display_order;
INSERT INTO cms.legal_content (content_key, name, body, display_order)
  VALUES (btrim('registration-2'), btrim('Registration line 2'), coalesce('CIN: U65999MH2005PLC155485', ''),
          coalesce(2, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.legal_content)))
  ON CONFLICT (content_key) DO UPDATE
     SET name = EXCLUDED.name, body = EXCLUDED.body, display_order = EXCLUDED.display_order;
INSERT INTO cms.legal_content (content_key, name, body, display_order)
  VALUES (btrim('trading'), btrim('Trading disclosure'), coalesce('Equities: Trading through SBICAP Securities Limited I Website: www.sbisecurities.in SEBI Registration No.: Stock Broker: INZ000200032 | DP Registration No.: IN-DP-314-2017 | Research Analyst : INH000000602 | IRDAI Corporate Agency Reg. No. CA0103; AMFI Reg. No. ARN-0011 (Date of initial registration: 19th August 2005 and valid upto 18th February 2027); PFRDA Reg. No. POP26092018. In case of any grievances please write to complaints@sbicapsec.com DP related grievance can be sent to :dp.grievance@sbicapsec.com | NPS related grievance can be sent to : Npsgrievance@sbicapsec.com | Compliance officer - Mr.Srijith Menon , email -compliance@sbicapsec.com; Tel No.- 022 - 69316510', ''),
          coalesce(3, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.legal_content)))
  ON CONFLICT (content_key) DO UPDATE
     SET name = EXCLUDED.name, body = EXCLUDED.body, display_order = EXCLUDED.display_order;
INSERT INTO cms.legal_content (content_key, name, body, display_order)
  VALUES (btrim('authorization'), btrim('IRDAI authorisation'), coalesce('SBICAP Securities Limited is authorized by the Insurance Regulatory and Development Authority of India to act as a Corporate Agent from 01- April- 2025 to 31-March 2028 for procuring or soliciting insurance business of Life, General and Health under license number CA0103, Category: Composite. SBICAP Securities Ltd. does not underwrite the risk or act as an insurer. The advertisement contains only an indication of the cover offered. For more details on risk factors, terms, conditions and exclusions, please read the sales brochure carefully before concluding a sale. SBI Logo displayed belongs to State Bank of India and used by SBICAP Securities Limited under license. Personal information as submitted by you will be shared with SBICAP and insurer in order to complete your application. By continuing, you provide your consent for the above and authorize SBICAP Securities representatives to contact you through call, SMS, WhatsApp or E-mail for providing assistance towards the application process.', ''),
          coalesce(4, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.legal_content)))
  ON CONFLICT (content_key) DO UPDATE
     SET name = EXCLUDED.name, body = EXCLUDED.body, display_order = EXCLUDED.display_order;
INSERT INTO cms.legal_content (content_key, name, body, display_order)
  VALUES (btrim('warning'), btrim('Fraud warning'), coalesce('BEWARE OF SPURIOUS PHONE CALLS AND FICTITIOUS /FRAUDULENT OFFERSIRDAI is not involved in activities like selling insurance policies, announcing bonus or investment of premiums. Public receiving such phone calls are requested to lodge a police complaint. To read more, please click here - IRDAI Public Notice', ''),
          coalesce(5, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.legal_content)))
  ON CONFLICT (content_key) DO UPDATE
     SET name = EXCLUDED.name, body = EXCLUDED.body, display_order = EXCLUDED.display_order;
INSERT INTO cms.legal_content (content_key, name, body, display_order)
  VALUES (btrim('copyright'), btrim('Copyright'), coalesce('Copyright © 2024. All rights Reserved. SBICAP Securities Limited.Site is best viewed in edge browser, Firefox 38+, Chrome 50+ at 1366x768 pixel resolution. Windows 10 and above', ''),
          coalesce(6, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.legal_content)))
  ON CONFLICT (content_key) DO UPDATE
     SET name = EXCLUDED.name, body = EXCLUDED.body, display_order = EXCLUDED.display_order;

DELETE FROM cms.stock_index_letters;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('A'), coalesce('/stocks/a', ''),
          coalesce(1, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('B'), coalesce('/stocks/b', ''),
          coalesce(2, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('C'), coalesce('/stocks/c', ''),
          coalesce(3, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('D'), coalesce('/stocks/d', ''),
          coalesce(4, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('E'), coalesce('/stocks/e', ''),
          coalesce(5, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('F'), coalesce('/stocks/f', ''),
          coalesce(6, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('G'), coalesce('/stocks/g', ''),
          coalesce(7, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('H'), coalesce('/stocks/h', ''),
          coalesce(8, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('I'), coalesce('/stocks/i', ''),
          coalesce(9, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('J'), coalesce('/stocks/j', ''),
          coalesce(10, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('K'), coalesce('/stocks/k', ''),
          coalesce(11, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('L'), coalesce('/stocks/l', ''),
          coalesce(12, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('M'), coalesce('/stocks/m', ''),
          coalesce(13, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('N'), coalesce('/stocks/n', ''),
          coalesce(14, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('O'), coalesce('/stocks/o', ''),
          coalesce(15, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('P'), coalesce('/stocks/p', ''),
          coalesce(16, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('Q'), coalesce('/stocks/q', ''),
          coalesce(17, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('R'), coalesce('/stocks/r', ''),
          coalesce(18, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('S'), coalesce('/stocks/s', ''),
          coalesce(19, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('T'), coalesce('/stocks/t', ''),
          coalesce(20, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('U'), coalesce('/stocks/u', ''),
          coalesce(21, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('V'), coalesce('/stocks/v', ''),
          coalesce(22, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('W'), coalesce('/stocks/w', ''),
          coalesce(23, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('X'), coalesce('/stocks/x', ''),
          coalesce(24, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('Y'), coalesce('/stocks/y', ''),
          coalesce(25, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('Z'), coalesce('/stocks/z', ''),
          coalesce(26, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('0-9'), coalesce('/stocks/0-9', ''),
          coalesce(27, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;
INSERT INTO cms.stock_index_letters (letter, href, display_order)
  VALUES (btrim('All'), coalesce('/stocks/all', ''),
          coalesce(28, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_index_letters)))
  ON CONFLICT (letter) DO UPDATE
     SET href = EXCLUDED.href, display_order = EXCLUDED.display_order;

DELETE FROM cms.stock_links;
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty 50 Stocks Overview'), coalesce('/stocks', ''),
          coalesce(1, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Essential Resources for Nifty 50'), coalesce('/stocks', ''),
          coalesce(2, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Sorted by Sector'), coalesce('/stocks', ''),
          coalesce(3, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Organized by Value'), coalesce('/stocks', ''),
          coalesce(4, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Price-Based Nifty Stock List'), coalesce('/stocks', ''),
          coalesce(5, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Top Trending Nifty Stocks'), coalesce('/stocks', ''),
          coalesce(6, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Categorized by Cap'), coalesce('/stocks', ''),
          coalesce(7, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Ordered by Volume'), coalesce('/stocks', ''),
          coalesce(8, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Arranged by Returns'), coalesce('/stocks', ''),
          coalesce(9, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Listed by Performance'), coalesce('/stocks', ''),
          coalesce(10, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Current Trending Nifty Stocks'), coalesce('/stocks', ''),
          coalesce(11, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Grouped by Industry'), coalesce('/stocks', ''),
          coalesce(12, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Classified by Yield'), coalesce('/stocks', ''),
          coalesce(13, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Sorted by Market Cap'), coalesce('/stocks', ''),
          coalesce(14, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Listed by Price Move'), coalesce('/stocks', ''),
          coalesce(15, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Trending Nifty Stocks'), coalesce('/stocks', ''),
          coalesce(16, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Categorized by Theme'), coalesce('/stocks', ''),
          coalesce(17, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Arranged by Weight'), coalesce('/stocks', ''),
          coalesce(18, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Sorted by Turnover'), coalesce('/stocks', ''),
          coalesce(19, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Organized by Index'), coalesce('/stocks', ''),
          coalesce(20, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Trending Nifty Stocks'), coalesce('/stocks', ''),
          coalesce(21, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Grouped by Segment'), coalesce('/stocks', ''),
          coalesce(22, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Classified by Beta'), coalesce('/stocks', ''),
          coalesce(23, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Sorted by Delivery'), coalesce('/stocks', ''),
          coalesce(24, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));
INSERT INTO cms.stock_links (label, href, display_order)
  VALUES (btrim('Nifty Stocks Listed by PE Ratio'), coalesce('/stocks', ''),
          coalesce(25, (SELECT coalesce(max(display_order), 0) + 1 FROM cms.stock_links)));

COMMIT;
