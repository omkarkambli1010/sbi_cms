-- ============================================================================
-- 020_seo_files.sql — uploaded XML files for search engines.
--
-- sitemap.xml, and any other .xml an editor needs to publish (a sitemap index,
-- an image or news sitemap, a feed). The file is stored as text: it is
-- validated as well-formed XML by cms-backend before it reaches here, and the
-- public site serves it back byte for byte.
--
-- Same boundary as the rest of the schema: cms-backend reaches this table only
-- through the four routines below (SECURITY DEFINER, search_path pinned,
-- EXECUTE granted to sbi_cms_api by name).
-- ============================================================================

SET search_path = cms, public;

CREATE TABLE IF NOT EXISTS cms.seo_files (
  id          BIGSERIAL PRIMARY KEY,
  file_name   TEXT        NOT NULL UNIQUE,
  content     TEXT        NOT NULL,
  size_bytes  INTEGER     NOT NULL,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
  CONSTRAINT seo_files_name_chk CHECK (file_name ~ '^[a-z0-9][a-z0-9._-]{0,98}\.xml$')
);

-- List: everything except the body, which can be megabytes.
CREATE OR REPLACE FUNCTION cms.seo_file_list()
RETURNS TABLE (id BIGINT, file_name TEXT, size_bytes INTEGER, created_at TIMESTAMPTZ, updated_at TIMESTAMPTZ)
LANGUAGE sql STABLE
SECURITY DEFINER SET search_path = cms, public
AS $$
  SELECT f.id, f.file_name, f.size_bytes, f.created_at, f.updated_at
    FROM cms.seo_files f
   ORDER BY f.file_name;
$$;

-- Get: one file with its body (the dashboard preview and the public site).
CREATE OR REPLACE FUNCTION cms.seo_file_get(p_file_name TEXT)
RETURNS TABLE (id BIGINT, file_name TEXT, content TEXT, size_bytes INTEGER, updated_at TIMESTAMPTZ)
LANGUAGE sql STABLE
SECURITY DEFINER SET search_path = cms, public
AS $$
  SELECT f.id, f.file_name, f.content, f.size_bytes, f.updated_at
    FROM cms.seo_files f
   WHERE f.file_name = p_file_name;
$$;

-- Upsert: uploading a name that exists replaces it.
CREATE OR REPLACE FUNCTION cms.seo_file_upsert(p_file_name TEXT, p_content TEXT)
RETURNS TABLE (id BIGINT, file_name TEXT, size_bytes INTEGER, created_at TIMESTAMPTZ, updated_at TIMESTAMPTZ)
LANGUAGE sql
SECURITY DEFINER SET search_path = cms, public
AS $$
  INSERT INTO cms.seo_files AS f (file_name, content, size_bytes)
  VALUES (p_file_name, p_content, octet_length(p_content))
  ON CONFLICT (file_name) DO UPDATE
     SET content = EXCLUDED.content,
         size_bytes = EXCLUDED.size_bytes,
         updated_at = now()
  RETURNING f.id, f.file_name, f.size_bytes, f.created_at, f.updated_at;
$$;

CREATE OR REPLACE FUNCTION cms.seo_file_delete(p_file_name TEXT)
RETURNS TABLE (deleted BOOLEAN)
LANGUAGE sql
SECURITY DEFINER SET search_path = cms, public
AS $$
  WITH d AS (DELETE FROM cms.seo_files WHERE file_name = p_file_name RETURNING 1)
  SELECT EXISTS (SELECT 1 FROM d);
$$;

REVOKE ALL ON FUNCTION cms.seo_file_list() FROM PUBLIC;
REVOKE ALL ON FUNCTION cms.seo_file_get(TEXT) FROM PUBLIC;
REVOKE ALL ON FUNCTION cms.seo_file_upsert(TEXT, TEXT) FROM PUBLIC;
REVOKE ALL ON FUNCTION cms.seo_file_delete(TEXT) FROM PUBLIC;

DO $grants$
BEGIN
  IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'sbi_cms_api') THEN
    GRANT EXECUTE ON FUNCTION cms.seo_file_list() TO sbi_cms_api;
    GRANT EXECUTE ON FUNCTION cms.seo_file_get(TEXT) TO sbi_cms_api;
    GRANT EXECUTE ON FUNCTION cms.seo_file_upsert(TEXT, TEXT) TO sbi_cms_api;
    GRANT EXECUTE ON FUNCTION cms.seo_file_delete(TEXT) TO sbi_cms_api;
  END IF;
END
$grants$;
