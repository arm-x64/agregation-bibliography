WITH keyed AS (
 SELECT *, regexp_replace(lower(title),'[^[:alnum:]]','','g') AS key,
 regexp_replace(replace(lower(coalesce(publisher,'')),'éditions',''),'[^[:alnum:]]','','g') AS pub
 FROM book
)
SELECT a.book_id AS id_a,b.book_id AS id_b,a.title,b.title,a.authors,a.publisher,b.publisher,
 a.publication_year AS year_a,b.publication_year AS year_b,a.edition_label,b.edition_label,a.isbn,b.isbn
FROM keyed a JOIN keyed b ON a.key=b.key AND a.book_id<b.book_id AND a.authors=b.authors
 AND a.volume IS NOT DISTINCT FROM b.volume AND a.pub=b.pub
WHERE a.pub<>'' AND ((a.isbn IS NULL) OR (b.isbn IS NULL))
 AND (a.publication_year=b.publication_year OR a.publication_year IS NULL OR b.publication_year IS NULL)
 AND (a.edition_label=b.edition_label OR a.edition_label IS NULL OR b.edition_label IS NULL)
ORDER BY (a.publication_year=b.publication_year) DESC NULLS LAST,
 (a.edition_label=b.edition_label) DESC NULLS LAST,
 (a.isbn IS NOT NULL OR b.isbn IS NOT NULL) DESC,a.book_id
LIMIT 30;
