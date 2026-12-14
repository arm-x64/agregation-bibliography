-- 12_populate_import_field_mapping.sql
-- Define how each CSV source column maps to the catalogue.

INSERT INTO import_field_mapping (
    source_filename,
    source_column,
    target_table,
    target_column,
    transformation_rule,
    requires_review,
    notes
)
VALUES

-- 1. agreg_maths_books.csv
(
    'agreg_maths_books.csv',
    'title',
    'edition',
    'title',
    'TRIM',
    TRUE,
    'Review title formatting before catalogue insertion.'
),
(
    'agreg_maths_books.csv',
    'author',
    'author',
    'display_name',
    'MANUAL_REVIEW',
    TRUE,
    'Author names may contain multiple authors.'
),
(
    'agreg_maths_books.csv',
    'publisher',
    'publisher',
    'name',
    'TRIM',
    TRUE,
    'Publisher names may have spelling variations.'
),
(
    'agreg_maths_books.csv',
    'year',
    'edition',
    'publication_year',
    'PARSE_INTEGER',
    TRUE,
    'Validate year before insertion.'
),
(
    'agreg_maths_books.csv',
    'ISBN',
    'edition',
    'isbn',
    'TRIM',
    TRUE,
    'Preserve ISBN as text.'
),
(
    'agreg_maths_books.csv',
    'subject',
    'subject',
    'name',
    'MANUAL_REVIEW',
    TRUE,
    'Subject values may contain multiple subjects.'
),

-- 2. agreg_skyhost_eu_bibliographie.csv
(
    'agreg_skyhost_eu_bibliographie.csv',
    'title',
    'edition',
    'title',
    'TRIM',
    TRUE,
    'Review title formatting before catalogue insertion.'
),
(
    'agreg_skyhost_eu_bibliographie.csv',
    'author',
    'author',
    'display_name',
    'MANUAL_REVIEW',
    TRUE,
    'Author names may contain multiple authors.'
),
(
    'agreg_skyhost_eu_bibliographie.csv',
    'publisher',
    'publisher',
    'name',
    'TRIM',
    TRUE,
    'Publisher names may have spelling variations.'
),
(
    'agreg_skyhost_eu_bibliographie.csv',
    'year',
    'edition',
    'publication_year',
    'PARSE_INTEGER',
    TRUE,
    'Validate year before insertion.'
),
(
    'agreg_skyhost_eu_bibliographie.csv',
    'ISBN',
    'edition',
    'isbn',
    'TRIM',
    TRUE,
    'Preserve ISBN as text.'
),
(
    'agreg_skyhost_eu_bibliographie.csv',
    'edition',
    'edition',
    'edition_number',
    'TRIM',
    TRUE,
    'Preserve original edition description.'
),
(
    'agreg_skyhost_eu_bibliographie.csv',
    'subject',
    'subject',
    'name',
    'MANUAL_REVIEW',
    TRUE,
    'Review subject classification.'
),

-- 3. bibliographie_agregation_2026.csv
(
    'bibliographie_agregation_2026.csv',
    'Titre et tomes',
    'edition',
    'title',
    'MANUAL_REVIEW',
    TRUE,
    'May contain volume information in the title.'
),
(
    'bibliographie_agregation_2026.csv',
    'Auteurs',
    'author',
    'display_name',
    'MANUAL_REVIEW',
    TRUE,
    'Review OCR-extracted author names.'
),
(
    'bibliographie_agregation_2026.csv',
    'Éditeur (extraction OCR)',
    'publisher',
    'name',
    'MANUAL_REVIEW',
    TRUE,
    'OCR extraction may contain errors.'
),
(
    'bibliographie_agregation_2026.csv',
    'Nombre(s) d’exemplaires',
    NULL,
    NULL,
    'MANUAL_REVIEW',
    TRUE,
    'Determine whether this is an owned-copy count or a source-library count.'
),
(
    'bibliographie_agregation_2026.csv',
    'Transcription OCR complète',
    NULL,
    NULL,
    'PRESERVE_RAW',
    FALSE,
    'Keep complete OCR transcription in import_row.raw_data.'
),

-- 4. bibliography_agregation_online_2026.csv
(
    'bibliography_agregation_online_2026.csv',
    'Titre',
    'edition',
    'title',
    'TRIM',
    TRUE,
    'Review title formatting.'
),
(
    'bibliography_agregation_online_2026.csv',
    'Auteurs',
    'author',
    'display_name',
    'MANUAL_REVIEW',
    TRUE,
    'Author names may contain multiple authors.'
),
(
    'bibliography_agregation_online_2026.csv',
    'Éditeur',
    'publisher',
    'name',
    'TRIM',
    TRUE,
    'Review publisher names.'
),
(
    'bibliography_agregation_online_2026.csv',
    'Année',
    'edition',
    'publication_year',
    'PARSE_INTEGER',
    TRUE,
    'Validate year before insertion.'
),
(
    'bibliography_agregation_online_2026.csv',
    'Édition',
    'edition',
    'edition_number',
    'TRIM',
    TRUE,
    'Preserve original edition description.'
),
(
    'bibliography_agregation_online_2026.csv',
    'URL / Référence',
    NULL,
    NULL,
    'PRESERVE_RAW',
    FALSE,
    'Keep source reference in import_row.raw_data.'
);

-- Check the mapping definitions.
SELECT
    source_filename,
    source_column,
    target_table,
    target_column,
    transformation_rule,
    requires_review
FROM import_field_mapping
ORDER BY source_filename, source_column;