-- NEW SERVER, step 1. Query Tool on the `postgres` database, as postgres.
-- Replace both passwords before running. Safe to run again.

DO $roles$
BEGIN
  -- Owns the schema. Used for migrations.
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'sbi_cms') THEN
    CREATE ROLE sbi_cms LOGIN PASSWORD 'REPLACE_WITH_OWNER_PASSWORD';
  END IF;

  -- Used by the running backend: reads and writes the cms tables with plain SQL (see db/grant-api-role.sql).
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'sbi_cms_api') THEN
    CREATE ROLE sbi_cms_api LOGIN PASSWORD 'REPLACE_WITH_API_PASSWORD'
      NOSUPERUSER NOCREATEDB NOCREATEROLE;
  END IF;
END
$roles$;
