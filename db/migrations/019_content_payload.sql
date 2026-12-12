-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 019_content_payload.sql — content_blocks/content_items in the public payload.
--
-- section_items_json (007) is a branch per home fold, keyed by section key. It
-- is not rewritten here: it is renamed, and a thin wrapper of the same name
-- calls it and adds a `content` member for any section that has content rows.
-- Home folds have none, so their payload is byte-for-byte what it was; a
-- shared fold (faq, app-promo, sticky-nudge, research) placed on an inner page
-- is served by the legacy branch, because its rows are in the old tables.
-- ============================================================================

SET search_path = cms, public;
