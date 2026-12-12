-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 011_payload_merge_fix.sql — one pair of brackets.
--
-- 007 built each section like this:
--
--   v_sections := v_sections || jsonb_build_object(...) || cms.section_items_json(...);
--
-- `||` is left-associative, so that reads as
--
--   (v_sections || shell) || items
--
-- and `jsonb_array || jsonb_object` APPENDS the object as a new element. The
-- shell went in as one entry and the fold's own rows went in as a second,
-- so the home page came back with thirty sections instead of fifteen: every
-- odd entry a shell with no content, every even one content with no key.
--
-- The intent was to merge the two objects and append the result once. Object
-- against object is a merge; array against object is an append. The fix is to
-- make the merge happen first.
-- ============================================================================

SET search_path = cms, public;
