-- 15_analyse_import_edition_candidates.sql
-- Analyse completeness of the unified imported bibliography.

SELECT
    source_filename,

    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(title_raw), '') IS NOT NULL
    ) AS records_with_title,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(author_raw), '') IS NOT NULL
    ) AS records_with_author,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(publisher_raw), '') IS NOT NULL
    ) AS records_with_publisher,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(publication_year_raw), '') IS NOT NULL
    ) AS records_with_year,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(isbn_raw), '') IS NOT NULL
    ) AS records_with_isbn,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(edition_raw), '') IS NOT NULL
    ) AS records_with_edition,

    COUNT(*) FILTER (
        WHERE NULLIF(TRIM(subject_raw), '') IS NOT NULL
    ) AS records_with_subject

FROM import_edition_candidate
GROUP BY source_filename
ORDER BY source_filename;