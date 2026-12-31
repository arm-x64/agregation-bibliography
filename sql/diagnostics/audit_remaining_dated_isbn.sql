BEGIN READ ONLY;
WITH c AS (
 SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.volume,
 array_agg(DISTINCT ib.source_filename ORDER BY ib.source_filename) AS sources,
 bool_or(ib.source_filename ~* 'rapport_2026-online|numerique|digital|ebook') AS possible_digital,
 bool_or(ib.source_filename ~* 'rapport_2026[.]csv|malle-lyon|irems|catalogue|bibliotheque') AS physical_source
 FROM book b JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
 WHERE b.isbn IS NULL AND b.publication_year >=1970 AND b.publisher IS NOT NULL AND b.authors IS NOT NULL
 GROUP BY b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.volume
)
SELECT count(*) AS dated_candidates,count(*) FILTER(WHERE physical_source AND NOT possible_digital) AS physical_candidates,count(*) FILTER(WHERE edition_label IS NOT NULL) AS edition_specific FROM c;
WITH c AS (
 SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.volume,
 array_agg(DISTINCT ib.source_filename ORDER BY ib.source_filename) AS sources,
 bool_or(ib.source_filename ~* 'rapport_2026-online|numerique|digital|ebook') AS possible_digital,
 bool_or(ib.source_filename ~* 'rapport_2026[.]csv|malle-lyon|irems|catalogue|bibliotheque') AS physical_source
 FROM book b JOIN book_source s USING(book_id) JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
 WHERE b.isbn IS NULL AND b.publication_year >=1970 AND b.publisher IS NOT NULL AND b.authors IS NOT NULL
 GROUP BY b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.volume
)
SELECT to_jsonb(c) AS evidence FROM c ORDER BY physical_source DESC,possible_digital,edition_label IS NULL,book_id;
ROLLBACK;
