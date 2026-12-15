-- ============================================================
-- migrations/002_add_location_address.sql
-- Adds address and phone to location. Safe to re-run.
--
-- Run:
--   psql -d <db> -v ON_ERROR_STOP=1 -f sql/migrations/002_add_location_address.sql
-- ============================================================

ALTER TABLE location
    ADD COLUMN IF NOT EXISTS address TEXT,
    ADD COLUMN IF NOT EXISTS phone TEXT;
