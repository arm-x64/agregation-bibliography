WITH normalized_books AS (
    SELECT
        book_id,
        NULLIF(
            REGEXP_REPLACE(UPPER(isbn), '[-[:space:]]', '', 'g'),
            ''
        ) AS normalized_isbn,
        NULLIF(
            LOWER(TRIM(REGEXP_REPLACE(title, '\s+', ' ', 'g'))),
            ''
        ) AS normalized_title,
        NULLIF(
            LOWER(TRIM(REGEXP_REPLACE(authors, '\s+', ' ', 'g'))),
            ''
        ) AS normalized_authors,
        publication_year,
        LOWER(TRIM(publisher)) AS normalized_publisher,
        LOWER(TRIM(edition_label)) AS normalized_edition,
        LOWER(TRIM(volume)) AS normalized_volume
    FROM public.book
),
duplicate_groups AS (
    SELECT
        '1. Same ISBN' AS match_type,
        COUNT(*) AS occurrences
    FROM normalized_books
    WHERE normalized_isbn IS NOT NULL
    GROUP BY normalized_isbn
    HAVING COUNT(*) > 1
 
    UNION ALL
 
    SELECT
        '2. Same title, authors, publisher, year, edition and volume',
        COUNT(*)
    FROM normalized_books
    WHERE normalized_title IS NOT NULL
      AND normalized_authors IS NOT NULL
    GROUP BY
        normalized_title,
        normalized_authors,
        normalized_publisher,
        publication_year,
        normalized_edition,
        normalized_volume
    HAVING COUNT(*) > 1
 
    UNION ALL
 
    SELECT
        '3. Same title, authors and year',
        COUNT(*)
    FROM normalized_books
    WHERE normalized_title IS NOT NULL
      AND normalized_authors IS NOT NULL
    GROUP BY
        normalized_title,
        normalized_authors,
        publication_year
    HAVING COUNT(*) > 1
 
    UNION ALL
 
    SELECT
        '4. Same title and authors',
        COUNT(*)
    FROM normalized_books
    WHERE normalized_title IS NOT NULL
      AND normalized_authors IS NOT NULL
    GROUP BY
        normalized_title,
        normalized_authors
    HAVING COUNT(*) > 1
 
    UNION ALL
 
    SELECT
        '5. Same title only',
        COUNT(*)
    FROM normalized_books
    WHERE normalized_title IS NOT NULL
    GROUP BY normalized_title
    HAVING COUNT(*) > 1
)
SELECT
    match_type,
    COUNT(*) AS duplicate_groups,
    SUM(occurrences) AS affected_books,
    SUM(occurrences - 1) AS potential_redundant_records
FROM duplicate_groups
GROUP BY match_type
ORDER BY match_type;