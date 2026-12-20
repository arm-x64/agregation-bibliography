SELECT
    a.alias_id,
    b.book_id,
    b.title,
    b.authors AS original_authors,
    a.canonical_name AS proposed_authors,
    b.publisher,
    b.publication_year,
    b.edition_label,
    b.volume,
    b.isbn,
    a.verified
FROM public.book_normalized AS b
INNER JOIN public.book_author_alias AS a
    ON a.alias_name = b.authors
   AND a.title_key = b.title_key
WHERE b.authors IS DISTINCT FROM a.canonical_name
ORDER BY
    a.canonical_name,
    b.title,
    b.book_id;