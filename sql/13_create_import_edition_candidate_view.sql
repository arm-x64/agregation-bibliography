-- 14_create_import_edition_candidate_view.sql
-- Present the four CSV formats through one common structure.
-- Original JSONB data remains unchanged.

CREATE OR REPLACE VIEW import_edition_candidate AS
SELECT
    b.source_filename,
    r.import_row_id,
    r.source_row_number,

    COALESCE(
        r.raw_data->>'title',
        r.raw_data->>'Titre',
        r.raw_data->>'Titre et tomes'
    ) AS title_raw,

    COALESCE(
        r.raw_data->>'author',
        r.raw_data->>'Auteurs'
    ) AS author_raw,

    COALESCE(
        r.raw_data->>'publisher',
        r.raw_data->>'Éditeur',
        r.raw_data->>'Éditeur (extraction OCR)'
    ) AS publisher_raw,

    COALESCE(
        r.raw_data->>'year',
        r.raw_data->>'Année'
    ) AS publication_year_raw,

    r.raw_data->>'ISBN' AS isbn_raw,

    COALESCE(
        r.raw_data->>'edition',
        r.raw_data->>'Édition'
    ) AS edition_raw,

    r.raw_data->>'subject' AS subject_raw,

    r.raw_data->>'Nombre(s) d’exemplaires'
        AS copy_count_raw,

    r.raw_data->>'URL / Référence'
        AS source_reference_raw,

    r.raw_data->>'Transcription OCR complète'
        AS ocr_transcription_raw,

    r.raw_data AS original_data

FROM import_batch b
JOIN import_row r
    ON r.batch_id = b.batch_id
WHERE b.batch_status = 'IMPORTED';