WITH resolved_books AS (
    SELECT
        b.book_id,
        b.title,
        b.title_key,
        b.authors,
        b.publisher,
        b.publication_year,
        b.edition_label,
        b.volume,
        b.isbn,
        b.subtitle,
        b."language",
 
        COALESCE(
            LOWER(BTRIM(a.canonical_name)),
            NULLIF(BTRIM(b.authors_key), '')
        ) AS resolved_authors,
 
        NULLIF(BTRIM(b.publisher_key), '') AS publisher_key,
        NULLIF(BTRIM(b.edition_key), '') AS edition_key,
        NULLIF(BTRIM(b.volume_key), '') AS volume_key,
        NULLIF(BTRIM(b.isbn_key), '') AS isbn_key,
        NULLIF(BTRIM(b.subtitle_key), '') AS subtitle_key,
        NULLIF(BTRIM(b.language_key), '') AS language_key,
 
        (
            a.alias_id IS NOT NULL
            AND NOT a.verified
        ) AS uses_unverified_alias
 
    FROM public.book_normalized AS b
    LEFT JOIN public.book_author_alias AS a
        ON a.alias_name = b.authors
       AND a.title_key = b.title_key
 
    WHERE NULLIF(BTRIM(b.title_key), '') IS NOT NULL
),
 
duplicate_groups AS (
    SELECT
        r.title_key AS normalized_title,
        r.resolved_authors,
        COUNT(*) AS total_records,
 
        COUNT(DISTINCT r.volume_key) AS volume_count,
        COUNT(DISTINCT r.language_key) AS language_count,
        COUNT(DISTINCT r.subtitle_key) AS subtitle_count,
        COUNT(DISTINCT r.edition_key) AS edition_count,
        COUNT(DISTINCT r.isbn_key) AS isbn_count,
        COUNT(DISTINCT r.publication_year) AS year_count,
        COUNT(DISTINCT r.publisher_key) AS publisher_count,
 
        BOOL_OR(r.uses_unverified_alias) AS unverified_alias,
 
        BOOL_OR(
            r.volume_key IS NULL
            OR r.edition_key IS NULL
        ) AS incomplete_metadata,
 
        ARRAY_AGG(
            r.book_id ORDER BY r.book_id
        ) AS book_ids,
 
        ARRAY_AGG(DISTINCT r.authors)
            FILTER (WHERE r.authors IS NOT NULL)
            AS author_names,
 
        ARRAY_AGG(DISTINCT r.publisher)
            FILTER (WHERE r.publisher IS NOT NULL)
            AS publishers,
 
        ARRAY_AGG(DISTINCT r.publication_year)
            FILTER (WHERE r.publication_year IS NOT NULL)
            AS publication_years,
 
        ARRAY_AGG(DISTINCT r.edition_label)
            FILTER (WHERE r.edition_label IS NOT NULL)
            AS editions,
 
        ARRAY_AGG(DISTINCT r.volume)
            FILTER (WHERE r.volume IS NOT NULL)
            AS volumes,
 
        ARRAY_AGG(DISTINCT r.isbn)
            FILTER (WHERE r.isbn IS NOT NULL)
            AS isbn_values
 
    FROM resolved_books AS r
    WHERE r.resolved_authors IS NOT NULL
 
    GROUP BY
        r.title_key,
        r.resolved_authors
 
    HAVING COUNT(*) > 1
)
 
SELECT
    g.normalized_title,
    g.resolved_authors,
    g.total_records,
 
    CASE
        WHEN g.volume_count > 1
            THEN 'REVIEW_VOLUME'
        WHEN g.language_count > 1
            THEN 'REVIEW_LANGUAGE'
        WHEN g.subtitle_count > 1
            THEN 'REVIEW_SUBTITLE'
        WHEN g.edition_count > 1
            THEN 'REVIEW_EDITION'
        WHEN g.isbn_count > 1
            THEN 'REVIEW_ISBN'
        WHEN g.year_count > 1
            THEN 'REVIEW_YEAR'
        WHEN g.publisher_count > 1
            THEN 'REVIEW_PUBLISHER'
        WHEN g.unverified_alias
            THEN 'REVIEW_ALIAS'
        WHEN g.incomplete_metadata
            THEN 'REVIEW_INCOMPLETE'
        ELSE 'LIKELY_DUPLICATE'
    END AS classification,
 
    g.book_ids,
    g.author_names,
    g.publishers,
    g.publication_years,
    g.editions,
    g.volumes,
    g.isbn_values
 
FROM duplicate_groups AS g
 
ORDER BY
    g.total_records DESC,
    g.normalized_title,
    g.resolved_authors;