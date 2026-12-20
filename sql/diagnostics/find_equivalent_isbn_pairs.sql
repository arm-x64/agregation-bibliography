WITH normalized AS (
 SELECT *, regexp_replace(coalesce(isbn,''),'[^0-9Xx]','','g') AS code FROM book
), keyed AS (
 SELECT *, CASE WHEN code ~ '^[0-9]{9}[0-9Xx]$' THEN '978'||left(code,9)
 WHEN code ~ '^(978|979)[0-9]{10}$' THEN left(code,12) END AS prefix FROM normalized
)
SELECT a.book_id AS id_a,b.book_id AS id_b,a.code,b.code,a.title,b.title,a.authors,b.authors,
 a.publication_year AS year_a,b.publication_year AS year_b,a.edition_label AS edition_a,b.edition_label AS edition_b
FROM keyed a JOIN keyed b ON a.prefix=b.prefix AND a.book_id<b.book_id
ORDER BY (a.authors=b.authors AND a.publication_year=b.publication_year) DESC NULLS LAST,a.book_id,b.book_id;
