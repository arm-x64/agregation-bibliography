SELECT
    title_key AS normalized_title,
 
    COUNT(*) AS total_records,
 
    COUNT(DISTINCT authors_key) AS author_variants,
 
    ARRAY_AGG(
        book_id ORDER BY book_id
    ) AS book_ids,
 
    ARRAY_AGG(
        DISTINCT authors ORDER BY authors
    ) AS author_names,
 
    ARRAY_AGG(
        DISTINCT publisher ORDER BY publisher
    ) FILTER (
        WHERE publisher IS NOT NULL
    ) AS publishers,
 
    ARRAY_AGG(
        DISTINCT publication_year ORDER BY publication_year
    ) FILTER (
        WHERE publication_year IS NOT NULL
    ) AS publication_years,
 
    ARRAY_AGG(
        DISTINCT edition_label ORDER BY edition_label
    ) FILTER (
        WHERE edition_label IS NOT NULL
    ) AS editions,
 
    ARRAY_AGG(
        DISTINCT isbn ORDER BY isbn
    ) FILTER (
        WHERE isbn_key IS NOT NULL
    ) AS isbn_values
 
FROM book_normalized
 
WHERE title_key IS NOT NULL
  AND authors_key IS NOT NULL
 
GROUP BY title_key
 
HAVING COUNT(*) > 1
   AND COUNT(DISTINCT authors_key) > 1
 
ORDER BY
    total_records DESC,
    author_variants DESC,
    normalized_title;