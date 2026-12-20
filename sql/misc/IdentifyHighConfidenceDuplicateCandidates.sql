SELECT
    b.title_key AS normalized_title,
    b.authors_key AS normalized_authors,
    b.subtitle_key,
    b.volume_key,
    b.edition_key,
    b.language_key,
    COUNT(*) AS total_records,
    COUNT(*) - 1 AS potential_duplicates,
 
    ARRAY_AGG(
        b.book_id ORDER BY b.book_id
    ) AS book_ids,
 
    ARRAY_AGG(DISTINCT b.title)
        FILTER (WHERE b.title IS NOT NULL) AS titles,
 
    ARRAY_AGG(DISTINCT b.authors)
        FILTER (WHERE b.authors IS NOT NULL) AS author_names,
 
    ARRAY_AGG(DISTINCT b.publisher)
        FILTER (WHERE b.publisher IS NOT NULL) AS publishers,
 
    ARRAY_AGG(DISTINCT b.publication_year)
        FILTER (WHERE b.publication_year IS NOT NULL) AS publication_years,
 
    ARRAY_AGG(DISTINCT b.isbn)
        FILTER (WHERE b.isbn IS NOT NULL) AS isbn_values
 
FROM public.book_normalized AS b
 
WHERE NULLIF(BTRIM(b.title_key), '') IS NOT NULL
  AND NULLIF(BTRIM(b.authors_key), '') IS NOT NULL
 
GROUP BY
    b.title_key,
    b.authors_key,
    b.subtitle_key,
    b.volume_key,
    b.edition_key,
    b.language_key
 
HAVING COUNT(*) > 1
   AND COUNT(DISTINCT NULLIF(b.isbn_key, '')) <= 1
   AND COUNT(DISTINCT NULLIF(b.publisher_key, '')) <= 1
   AND COUNT(DISTINCT b.publication_year) <= 1
 
ORDER BY
    total_records DESC,
    normalized_title,
    normalized_authors;