-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 023_sector_sprint2.sql — the Sector Snapshot page is Sprint 2.
--
-- The page is hidden from the CMS: no public payload, no section list, not in
-- the Overview counts. Anything already stored is kept.
--
-- A rule in the routines, not pages.is_active = FALSE: on a new machine the
-- seeds run after the migrations, so a flag set here could not cover rows that
-- do not exist yet.
--
-- To bring it back in Sprint 2: add a migration that makes cms.page_in_cms()
-- return TRUE, then uncomment SECTOR in pages.ts, the Sector block in
-- scripts/generate-pages-seed.mjs, db/seeds/006_sector.sql and the 'sector'
-- entry in db/seeds/007_inner_shared.sql, and run
-- `node scripts/sync-registry.mjs` and `npm run db:seed` as needed.
-- ============================================================================

SET search_path = cms, public;
