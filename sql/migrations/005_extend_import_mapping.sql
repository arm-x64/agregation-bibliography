-- ============================================================
-- migrations/005_extend_import_mapping.sql
-- Recreates the view import_book_candidate with the extra columns found
-- in the newly added CSV files (notes, source_url/source, cote,
-- reference_key, lessons). source_reference_raw is replaced by
-- source_url_raw. Safe to re-run.
--
--   psql -d <db> -v ON_ERROR_STOP=1 -f sql/migrations/005_extend_import_mapping.sql
-- ============================================================

BEGIN;

\ir ../06_create_import_book_candidate_view.sql

COMMIT;
