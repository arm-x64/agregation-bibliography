WITH normalized_books AS (
    SELECT
        book_id,
        title,
        subtitle,
        authors,
        publisher,
        publication_year,
        edition_label,
        volume,
        isbn,
        "language",
        subject,
        notes,
        NULLIF(
            LOWER(TRIM(REGEXP_REPLACE(title, '\s+', ' ', 'g'))),
            ''
        ) AS title_key,
        NULLIF(
            LOWER(TRIM(REGEXP_REPLACE(authors, '\s+', ' ', 'g'))),
            ''
        ) AS authors_key,
        LOWER(TRIM(publisher)) AS publisher_key,
        LOWER(TRIM(edition_label)) AS edition_key,
        LOWER(TRIM(volume)) AS volume_key
    FROM public.book
)
SELECT
    MIN(book_id) AS group_id,
    COUNT(*) AS duplicate_count,
    COUNT(*) - 1 AS potential_redundant_records,
    ARRAY_AGG(book_id ORDER BY book_id) AS book_ids,
    MIN(title) AS title,
    MIN(authors) AS authors,
    MIN(publisher) AS publisher,
    publication_year,
    MIN(edition_label) AS edition,
    MIN(volume) AS volume,
    ARRAY_AGG(DISTINCT isbn) AS isbn_values,
    ARRAY_AGG(DISTINCT subtitle) AS subtitles,
    ARRAY_AGG(DISTINCT "language") AS languages,
    ARRAY_AGG(DISTINCT subject) AS subjects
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
ORDER BY
    duplicate_count DESC,
    title;