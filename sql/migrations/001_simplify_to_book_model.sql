-- ============================================================
-- migrations/001_simplify_to_book_model.sql
-- Upgrades a database built with the old work/edition schema to the
-- book model. Keeps import_batch and import_row (staged CSV data).
--
-- Drops: work, edition, author, publisher, subject, physical_copy,
--        edition_author, edition_subject, dependency (old),
--        import_field_mapping.
--
-- Run:
--   psql -d <db> -v ON_ERROR_STOP=1 -f sql/migrations/001_simplify_to_book_model.sql
-- This builds the current schema (it includes 04, hence the exam table and the
-- address columns), so 002 and 003 are not needed afterwards.
-- Then run sql/09_load_books_from_import.sql and sql/10_validate_database.sql.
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
\ir ../04_create_location_and_availability.sql

-- Same definition as section 4 of 05_create_import_staging.sql
-- (the staging tables themselves already exist).
CREATE TABLE book_source (
    book_id BIGINT NOT NULL,
    import_row_id UUID NOT NULL,

    PRIMARY KEY (book_id, import_row_id),

    CONSTRAINT fk_book_source_book
        FOREIGN KEY (book_id)
        REFERENCES book(book_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_book_source_import_row
        FOREIGN KEY (import_row_id)
        REFERENCES import_row(import_row_id)
        ON DELETE CASCADE
);

CREATE INDEX idx_book_source_import_row
    ON book_source(import_row_id);

\ir ../06_create_import_book_candidate_view.sql
\ir ../07_create_analysis_views.sql
\ir ../08_create_availability_views.sql

COMMIT;
