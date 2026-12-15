-- ============================================================
-- migrations/001_simplify_to_book_model.sql
-- Upgrades a database built with the old work/edition schema to the
-- book model. Keeps import_batch and import_row (staged CSV data).
--
-- Drops: work, edition, author, publisher, subject, physical_copy,
--        edition_author, edition_subject, dependency (old),
--        import_field_mapping.
--
-- Run from the sql/ directory or any directory:
--   psql -d <db> -v ON_ERROR_STOP=1 -f sql/migrations/001_simplify_to_book_model.sql
-- Then run sql/06_load_books_from_import.sql and sql/08_validate_database.sql.
-- ============================================================

BEGIN;

DROP VIEW IF EXISTS import_edition_candidate;
DROP TABLE IF EXISTS import_field_mapping;

DROP TABLE IF EXISTS dependency;
DROP FUNCTION IF EXISTS prevent_dependency_cycles();
DROP TABLE IF EXISTS physical_copy;
DROP TABLE IF EXISTS edition_author;
DROP TABLE IF EXISTS edition_subject;
DROP TABLE IF EXISTS edition;
DROP TABLE IF EXISTS work;
DROP TABLE IF EXISTS author;
DROP TABLE IF EXISTS publisher;
DROP TABLE IF EXISTS subject;

\ir ../01_create_book.sql
\ir ../02_create_dependency.sql
\ir ../03_prevent_dependency_cycles.sql

ALTER TABLE import_row
    ADD COLUMN book_id BIGINT,
    ADD CONSTRAINT fk_import_row_book
        FOREIGN KEY (book_id)
        REFERENCES book(book_id)
        ON DELETE SET NULL;

CREATE INDEX idx_import_row_book_id ON import_row(book_id);

\ir ../05_create_import_book_candidate_view.sql
\ir ../07_create_analysis_views.sql

COMMIT;
