-- ============================================================
-- 06_create_import_book_candidate_view.sql
-- Maps the columns of all CSV schemas to one common shape.
-- Raw data in import_row.raw_data is never modified.
--
-- Column names seen so far:
--   title        title, Titre, Titre et tomes
--   author       author, Auteurs
--   publisher    publisher, Éditeur, Éditeur (extraction OCR)
--   year         year, Année
--   edition      edition, Édition
--   ISBN, subject, notes
--   source URL   source_url, source, URL / Référence
--   copies       Nombre(s) d’exemplaires (holdings list of the exam center)
--   library      cote (shelf mark of a library catalogue)
--   other        reference_key, lessons (Naereen's references.csv)
-- Empty cells become NULL. To support a new CSV schema, add its column
-- names to the COALESCE lists below, then re-run this script
-- (the view is dropped and recreated).
-- ============================================================

DROP VIEW IF EXISTS import_book_candidate;

CREATE VIEW import_book_candidate AS
SELECT
    b.source_filename,
    r.import_row_id,
    r.source_row_number,
    r.processing_status,

    COALESCE(
        NULLIF(btrim(r.raw_data->>'title'), ''),
        NULLIF(btrim(r.raw_data->>'Titre'), ''),
        NULLIF(btrim(r.raw_data->>'Titre et tomes'), '')
    ) AS title_raw,

    COALESCE(
        NULLIF(btrim(r.raw_data->>'author'), ''),
        NULLIF(btrim(r.raw_data->>'Auteurs'), '')
    ) AS author_raw,

    COALESCE(
        NULLIF(btrim(r.raw_data->>'publisher'), ''),
        NULLIF(btrim(r.raw_data->>'Éditeur'), ''),
        NULLIF(btrim(r.raw_data->>'Éditeur (extraction OCR)'), '')
    ) AS publisher_raw,

    COALESCE(
        NULLIF(btrim(r.raw_data->>'year'), ''),
        NULLIF(btrim(r.raw_data->>'Année'), '')
    ) AS publication_year_raw,

    NULLIF(btrim(r.raw_data->>'ISBN'), '') AS isbn_raw,

    COALESCE(
        NULLIF(btrim(r.raw_data->>'edition'), ''),
        NULLIF(btrim(r.raw_data->>'Édition'), '')
    ) AS edition_raw,

    NULLIF(btrim(r.raw_data->>'subject'), '') AS subject_raw,

    -- One number per volume, e.g. '2ex.; 1ex.'
    NULLIF(btrim(r.raw_data->>'Nombre(s) d’exemplaires'), '') AS copy_count_raw,

    NULLIF(btrim(r.raw_data->>'Transcription OCR complète'), '') AS ocr_transcription_raw,

    NULLIF(btrim(r.raw_data->>'notes'), '') AS notes_raw,

    COALESCE(
        NULLIF(btrim(r.raw_data->>'source_url'), ''),
        NULLIF(btrim(r.raw_data->>'source'), ''),
        NULLIF(btrim(r.raw_data->>'URL / Référence'), '')
    ) AS source_url_raw,

    NULLIF(btrim(r.raw_data->>'cote'), '') AS shelf_mark_raw,
    NULLIF(btrim(r.raw_data->>'reference_key'), '') AS reference_key_raw,
    NULLIF(btrim(r.raw_data->>'lessons'), '') AS lessons_raw,

    r.raw_data AS original_data

FROM import_batch b
JOIN import_row r
    ON r.batch_id = b.batch_id
WHERE b.batch_status = 'IMPORTED';
