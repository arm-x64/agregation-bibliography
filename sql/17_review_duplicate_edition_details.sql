-- 18_review_duplicate_edition_details.sql
-- Show all imported records whose normalized titles occur more than once.
-- This is a review report only: no records are modified or merged.

WITH duplicate_titles AS (
    SELECT
        LOWER(TRIM(title_raw)) AS normalized_title,
        COUNT(*) AS title_occurrences,
        COUNT(DISTINCT source_filename) AS source_count
    FROM import_edition_candidate
    WHERE NULLIF(TRIM(title_raw), '') IS NOT NULL
    GROUP BY LOWER(TRIM(title_raw))
    HAVING COUNT(*) > 1
)
SELECT
    d.normalized_title,
    d.title_occurrences,
    d.source_count,
    c.source_filename,
    c.source_row_number,
    c.title_raw,
    c.author_raw,
    c.publisher_raw,
    c.publication_year_raw,
    c.isbn_raw,
    c.edition_raw
FROM duplicate_titles d
JOIN import_edition_candidate c
    ON LOWER(TRIM(c.title_raw)) = d.normalized_title
ORDER BY
    d.normalized_title,
    c.source_filename,
    c.source_row_number;