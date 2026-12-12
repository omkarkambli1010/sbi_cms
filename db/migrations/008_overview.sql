-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 008_overview.sql — the dashboard's landing figures.
--
-- The Overview screen wants a handful of counts. It could ask for each list
-- and measure its length, but that ships every row of every table across the
-- wire to produce fifteen integers. One function, one round trip.
--
-- Counts are of rows an editor can act on, so inactive rows are included:
-- "12 FAQs, 2 switched off" is the useful reading, and hiding the disabled
-- ones would make the number disagree with the screen that lists them.
-- ============================================================================

SET search_path = cms, public;
