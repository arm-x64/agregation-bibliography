-- 16_find_incomplete_import_records.sql
-- Identify records requiring bibliographic enrichment.

SELECT
    source_filename,
    source_row_number,
    title_raw,
    author_raw,
    publisher_raw,
    publication_year_raw,
    isbn_raw,
    edition_raw
FROM import_edition_candidate
WHERE
    NULLIF(TRIM(author_raw), '') IS NULL
    OR NULLIF(TRIM(publisher_raw), '') IS NULL
    OR NULLIF(TRIM(publication_year_raw), '') IS NULL
    OR NULLIF(TRIM(isbn_raw), '') IS NULL
ORDER BY
    source_filename,
    source_row_number
LIMIT 50;