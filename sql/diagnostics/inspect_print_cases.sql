BEGIN READ ONLY;
SELECT (SELECT count(*) FROM book_record),(SELECT count(*) FROM import_row),
 (SELECT count(*) FROM book_source),(SELECT count(*) FROM book_availability),(SELECT count(*) FROM dependency);
WITH pairs AS (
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

), ids AS (SELECT a AS book_id FROM pairs UNION SELECT b FROM pairs UNION SELECT 1045 UNION SELECT 538 UNION SELECT 1358 UNION SELECT 839 UNION SELECT 1017)
SELECT b.book_id, to_jsonb(b),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=b.book_id),
 (SELECT jsonb_agg(to_jsonb(h)) FROM book_availability h WHERE h.book_id=b.book_id),
 (SELECT jsonb_agg(jsonb_build_array(s.import_row_id,i.raw_data) ORDER BY s.import_row_id) FROM book_source s JOIN import_row i USING(import_row_id) WHERE s.book_id=b.book_id)
FROM ids JOIN book b USING(book_id) ORDER BY b.book_id;
ROLLBACK;
