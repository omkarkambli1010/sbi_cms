-- Stored routines were removed from this migration: the backend now runs plain
-- parameterised SQL (backend: internal/db/queries.go). The public page/site
-- payload builders are the exception and live in 025_public_payload_functions.sql.

-- ============================================================================
-- 016_api_routine_boundary.sql — the stored routines become the only door.
--
-- The Go service (cms-backend) reaches the database through a dedicated role,
-- sbi_cms_api, that can EXECUTE routines and do nothing else: no SELECT, no
-- INSERT, no UPDATE, no DELETE on any table. For that to work, the routines
-- have to run with their owner's rights rather than the caller's, so every
-- routine in the cms schema is made SECURITY DEFINER.
--
-- Two things make SECURITY DEFINER safe here rather than a privilege hole:
--
--   * search_path is pinned on each routine. A definer routine that inherits
--     the caller's search_path can be made to resolve a name to an object the
--     caller planted; pinning it removes that.
--   * EXECUTE is revoked from PUBLIC and granted by name. A new routine is
--     therefore unreachable until someone decides it should be reachable.
--
-- The role itself is created by db/setup.sql (it needs CREATEROLE, which the
-- application owner deliberately lacks). If the role does not exist yet, the
-- grants at the end are skipped with a NOTICE and db/grant-api-role.sql applies
-- them once it does.
--
-- Idempotent: ALTER and REVOKE can be repeated, and nothing here drops data.
-- ============================================================================

SET search_path = cms, public;
