-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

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
