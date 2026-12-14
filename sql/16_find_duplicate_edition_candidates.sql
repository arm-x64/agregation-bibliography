-- 17_find_duplicate_edition_candidates.sql
-- Find exact title matches across imported sources.
-- This is a diagnostic query, not an automatic merge.

SELECT
    LOWER(TRIM(title_raw)) AS normalized_title,
    COUNT(*) AS occurrences,
    COUNT(DISTINCT source_filename) AS source_count,
    STRING_AGG(
        source_filename || ' (row ' || source_row_number || ')',
        '; ' ORDER BY source_filename, source_row_number
    ) AS source_records
FROM import_edition_candidate
WHERE NULLIF(TRIM(title_raw), '') IS NOT NULL
GROUP BY LOWER(TRIM(title_raw))
HAVING COUNT(*) > 1
ORDER BY occurrences DESC, normalized_title;