WITH normalized_books AS (
    SELECT
        NULLIF(REGEXP_REPLACE(UPPER(isbn), '[-[:space:]]', '', 'g'), '') AS isbn_key,
        NULLIF(LOWER(TRIM(REGEXP_REPLACE(title, '\s+', ' ', 'g'))), '') AS title_key,
        NULLIF(LOWER(TRIM(REGEXP_REPLACE(authors, '\s+', ' ', 'g'))), '') AS authors_key,
        publication_year,
        LOWER(TRIM(publisher)) AS publisher_key,
        LOWER(TRIM(edition_label)) AS edition_key,
        LOWER(TRIM(volume)) AS volume_key
    FROM public.book
),
duplicate_groups AS (
    SELECT
        CASE
            WHEN GROUPING(isbn_key) = 0 THEN '1. Same ISBN'
            WHEN GROUPING(publisher_key) = 0 THEN '2. Same title, authors, publisher, year, edition and volume'
            WHEN GROUPING(publication_year) = 0 THEN '3. Same title, authors and year'
            WHEN GROUPING(authors_key) = 0 THEN '4. Same title and authors'
            ELSE '5. Same title only'
        END AS match_type,
        COUNT(*) AS occurrences
    FROM normalized_books
    GROUP BY GROUPING SETS (
        (isbn_key),
        (title_key, authors_key, publisher_key, publication_year, edition_key, volume_key),
        (title_key, authors_key, publication_year),
        (title_key, authors_key),
        (title_key)
    )
    -- GROUPING distinguishes an absent grouping key from a genuinely NULL value.
    HAVING COUNT(*) > 1 AND CASE
        WHEN GROUPING(isbn_key) = 0 THEN isbn_key IS NOT NULL
        WHEN GROUPING(authors_key) = 0 THEN title_key IS NOT NULL AND authors_key IS NOT NULL
        ELSE title_key IS NOT NULL
    END
)
SELECT
    match_type,
    COUNT(*) AS duplicate_groups,
    SUM(occurrences) AS affected_books,
    SUM(occurrences - 1) AS potential_redundant_records
FROM duplicate_groups
GROUP BY match_type
ORDER BY match_type;
