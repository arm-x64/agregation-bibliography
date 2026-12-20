WITH normalized_books AS (
    SELECT
        book_id,
        NULLIF(
            LOWER(TRIM(REGEXP_REPLACE(title, '\s+', ' ', 'g'))),
            ''
        ) AS title_key,
        NULLIF(
            LOWER(TRIM(REGEXP_REPLACE(authors, '\s+', ' ', 'g'))),
            ''
        ) AS authors_key,
        LOWER(TRIM(publisher)) AS publisher_key,
        publication_year,
        LOWER(TRIM(edition_label)) AS edition_key,
        LOWER(TRIM(volume)) AS volume_key,
        NULLIF(
            REGEXP_REPLACE(UPPER(isbn), '[-[:space:]]', '', 'g'),
            ''
        ) AS isbn_key,
        NULLIF(
            LOWER(TRIM(REGEXP_REPLACE(subtitle, '\s+', ' ', 'g'))),
            ''
        ) AS subtitle_key,
        NULLIF(LOWER(TRIM("language")), '') AS language_key,
        NULLIF(LOWER(TRIM(subject)), '') AS subject_key,
        NULLIF(TRIM(notes), '') AS notes_key
    FROM public.book
),
duplicate_groups AS (
    SELECT
        MIN(book_id) AS group_id,
        COUNT(*) AS book_count,
        COUNT(DISTINCT isbn_key) AS isbn_count,
        COUNT(DISTINCT subtitle_key) AS subtitle_count,
        COUNT(DISTINCT language_key) AS language_count,
        COUNT(DISTINCT subject_key) AS subject_count,
        COUNT(DISTINCT notes_key) AS notes_count,
        COUNT(
            DISTINCT ROW(
                isbn_key,
                subtitle_key,
                language_key,
                subject_key,
                notes_key
            )
        ) AS metadata_variants
    FROM normalized_books
    WHERE title_key IS NOT NULL
      AND authors_key IS NOT NULL
    GROUP BY
        title_key,
        authors_key,
        publisher_key,
        publication_year,
        edition_key,
        volume_key
    HAVING COUNT(*) > 1
),
classified_groups AS (
    SELECT
        group_id,
        book_count,
        CASE
            WHEN metadata_variants = 1
                THEN 'A - Identical records'
            WHEN isbn_count > 1
                THEN 'C - Different ISBNs'
            WHEN subtitle_count > 1
                THEN 'D - Different subtitles'
            WHEN language_count > 1
                THEN 'E - Different languages'
            WHEN subject_count > 1
              OR notes_count > 1
                THEN 'F - Other metadata differences'
            ELSE 'B - Complementary metadata'
        END AS classification
    FROM duplicate_groups
)
SELECT
    classification,
    COUNT(*) AS duplicate_groups,
    SUM(book_count) AS affected_books,
    SUM(book_count - 1) AS potential_redundant_records
FROM classified_groups
GROUP BY classification
ORDER BY classification;