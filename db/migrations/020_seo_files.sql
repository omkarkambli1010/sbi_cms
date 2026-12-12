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
