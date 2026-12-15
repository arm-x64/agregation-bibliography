-- ============================================================
-- migrations/003_add_exam.sql
-- Supports one exam center per exam (Mathematics, Physics-Chemistry, ...).
--
--   * creates exam and adds location.exam_id;
--   * creates the exam 'Mathematics' and attaches the existing exam
--     center to it;
--   * replaces the "single exam center" index by "one per exam";
--   * book_access and book_study_candidates are recreated per exam
--     (see 08_create_availability_views.sql).
--
-- Requires 002_add_location_address.sql. Run:
--   psql -d <db> -v ON_ERROR_STOP=1 -f sql/migrations/003_add_exam.sql
-- Not meant to be run twice.
-- ============================================================

BEGIN;

CREATE TABLE exam (
    exam_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    name TEXT NOT NULL,
    notes TEXT,

    CONSTRAINT uq_exam_name UNIQUE (name),
    CONSTRAINT chk_exam_name_not_blank CHECK (btrim(name) <> '')
);

INSERT INTO exam (name) VALUES ('Mathematics');

ALTER TABLE location
    ADD COLUMN exam_id BIGINT,
    ADD CONSTRAINT fk_location_exam
        FOREIGN KEY (exam_id)
        REFERENCES exam (exam_id)
        ON DELETE RESTRICT;

UPDATE location
SET exam_id = (SELECT exam_id FROM exam WHERE name = 'Mathematics')
WHERE kind = 'EXAM_CENTER';

ALTER TABLE location
    ADD CONSTRAINT chk_location_exam
        CHECK ((kind = 'EXAM_CENTER') = (exam_id IS NOT NULL));

DROP INDEX uq_location_one_exam_center;

CREATE UNIQUE INDEX uq_location_one_center_per_exam
    ON location (exam_id)
    WHERE kind = 'EXAM_CENTER';

-- The views change shape (new exam columns), so they are dropped first.
DROP VIEW book_study_candidates;
DROP VIEW book_access;

\ir ../08_create_availability_views.sql

COMMIT;
