-- ============================================================================
-- Grants for the cms-backend role. Run as the schema owner (sbi_cms) AFTER the
-- role exists (db/setup.sql creates it) and after the migrations.
--
--   psql -U sbi_cms -h localhost -d sbi_cms -f db/grant-api-role.sql
--
-- Plain SQL, so pgAdmin's Query Tool can run it too. Safe to repeat.
--
-- cms-backend now runs plain SQL, so its role needs table access. It also keeps
-- EXECUTE for the few payload functions left (migration 025).
-- ============================================================================

GRANT USAGE ON SCHEMA cms TO sbi_cms_api;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA cms TO sbi_cms_api;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA cms TO sbi_cms_api;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA cms TO sbi_cms_api;
ALTER DEFAULT PRIVILEGES IN SCHEMA cms GRANT EXECUTE ON FUNCTIONS TO sbi_cms_api;
ALTER DEFAULT PRIVILEGES IN SCHEMA cms GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO sbi_cms_api;
ALTER DEFAULT PRIVILEGES IN SCHEMA cms GRANT USAGE, SELECT ON SEQUENCES TO sbi_cms_api;
