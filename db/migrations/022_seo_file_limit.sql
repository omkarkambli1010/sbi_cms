-- ============================================================================
-- 022_seo_file_limit.sql — at most 3 uploaded XML files, for now.
--
-- Enforced here rather than in the dashboard, so it also holds for a direct API
-- call and for two editors uploading at once. Replacing a file that exists is
-- not a new file and is always allowed. Nothing already stored is removed.
--
-- To change the limit, change it here and MAX_FILES in SeoFilesScreen.tsx.
-- ============================================================================

SET search_path = cms, public;

CREATE OR REPLACE FUNCTION cms.seo_file_upsert(p_file_name TEXT, p_content TEXT)
RETURNS TABLE (id BIGINT, file_name TEXT, size_bytes INTEGER, created_at TIMESTAMPTZ, updated_at TIMESTAMPTZ)
LANGUAGE plpgsql
SECURITY DEFINER SET search_path = cms, public
AS $$
#variable_conflict use_column
BEGIN
  -- One uploader at a time, or two could each count 2 and both add a third.
  PERFORM pg_advisory_xact_lock(hashtext('cms.seo_files'));

  IF NOT EXISTS (SELECT 1 FROM cms.seo_files f WHERE f.file_name = p_file_name)
     AND (SELECT count(*) FROM cms.seo_files) >= 3 THEN
    RAISE EXCEPTION 'You can keep up to 3 XML files. Delete one first, or upload with an existing name to replace it.'
      USING ERRCODE = 'restrict_violation';
  END IF;

  RETURN QUERY
    INSERT INTO cms.seo_files AS f (file_name, content, size_bytes)
    VALUES (p_file_name, p_content, octet_length(p_content))
    ON CONFLICT (file_name) DO UPDATE
       SET content = EXCLUDED.content,
           size_bytes = EXCLUDED.size_bytes,
           updated_at = now()
    RETURNING f.id, f.file_name, f.size_bytes, f.created_at, f.updated_at;
END;
$$;
