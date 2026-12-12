-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 005_home_functions_2.sql — CRUD for the remaining home-page folds.
--
-- Continues 004. Same seven operations per entity, same conventions; the
-- helpers (cms.reorder_rows, cms.reorder_rows_global, cms.section_id_for) are
-- defined there and reused here. Comments are lighter than 004's because the
-- pattern is established — only the departures from it are annotated.
-- ============================================================================

SET search_path = cms, public;
