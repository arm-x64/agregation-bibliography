WITH keys AS (
 SELECT b.*, regexp_replace(lower(title),'[^[:alnum:]]','','g') AS k,
 regexp_replace(replace(lower(coalesce(publisher,'')),'éditions',''),'[^[:alnum:]]','','g') AS pub
 FROM book b
)
SELECT a.book_id AS a,b.book_id AS b,a.title,a.authors,a.publisher,a.publication_year AS ay,b.publication_year AS by,
 a.edition_label AS ae,b.edition_label AS be,a.isbn AS ai,b.isbn AS bi,
 count(*) OVER () AS compatible_metadata_pairs
FROM keys a JOIN keys b ON a.book_id<b.book_id AND a.k=b.k AND a.authors=b.authors AND a.pub=b.pub
 AND a.volume IS NOT DISTINCT FROM b.volume
WHERE a.pub<>'' AND a.authors IS NOT NULL AND a.k<>''
 AND (a.publication_year=b.publication_year OR a.publication_year IS NULL OR b.publication_year IS NULL)
 AND (a.edition_label=b.edition_label OR a.edition_label IS NULL OR b.edition_label IS NULL)
 AND (a.isbn IS NULL OR b.isbn IS NULL)
ORDER BY (a.publication_year=b.publication_year) DESC NULLS LAST, (a.isbn IS NOT NULL OR b.isbn IS NOT NULL) DESC, a.book_id,b.book_id;
