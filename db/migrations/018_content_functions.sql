-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 018_content_functions.sql — the only door to content_blocks / content_items.
--
-- Same boundary as every other routine: SECURITY DEFINER with a pinned
-- search_path (016 does not reach routines created after it, so each one says
-- so itself), no dynamic SQL built from input, and sizes bounded.
-- ============================================================================

SET search_path = cms, public;
