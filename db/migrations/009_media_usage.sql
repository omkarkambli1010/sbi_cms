-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 009_media_usage.sql — make "is this image in use?" mean all of the schema.
--
-- cms.media_delete in 002 refuses to delete an asset that is referenced, and
-- checked the five tables that existed then. 003 added eighteen more that
-- point at media_assets. Left as it was, deleting a bento card's artwork
-- would succeed and silently null the card's reference, while deleting the
-- hero's mockup would be refused — the same action with two different
-- outcomes depending on which fold happened to use the file.
--
-- cms.media_usage also gives the dashboard something honest to show: not just
-- "in use" but where, so an editor can go and change those rows first.
-- ============================================================================

SET search_path = cms, public;
