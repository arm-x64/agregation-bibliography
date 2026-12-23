BEGIN READ ONLY;
WITH candidates AS (
 SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,
 i.import_row_id, ib.source_filename,i.raw_data,
 nullif(btrim(coalesce(i.raw_data->>'publisher',i.raw_data->>'Publisher')),'') AS raw_publisher,
 nullif(btrim(coalesce(i.raw_data->>'year',i.raw_data->>'Year')),'') AS raw_year
 FROM book b JOIN book_source s USING(book_id)
 JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
)
SELECT count(DISTINCT book_id) FILTER (WHERE publisher IS NULL AND raw_publisher IS NOT NULL) AS missing_publisher_with_raw,
 count(DISTINCT book_id) FILTER (WHERE publication_year IS NULL AND raw_year ~ '^[12][0-9]{3}$') AS missing_year_with_raw
FROM candidates;
WITH candidates AS (
 SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,
 i.import_row_id, ib.source_filename,i.raw_data,
 nullif(btrim(coalesce(i.raw_data->>'publisher',i.raw_data->>'Publisher')),'') AS raw_publisher,
 nullif(btrim(coalesce(i.raw_data->>'year',i.raw_data->>'Year')),'') AS raw_year
 FROM book b JOIN book_source s USING(book_id)
 JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
)
SELECT jsonb_build_object('book_id',book_id,'title',title,'authors',authors,'publisher',publisher,'year',publication_year,'edition',edition_label,'isbn',isbn,'raw',raw_data,'source',source_filename,'raw_id',import_row_id) AS evidence
FROM candidates WHERE (publisher IS NULL AND raw_publisher IS NOT NULL)
 OR (publication_year IS NULL AND raw_year ~ '^[12][0-9]{3}$')
ORDER BY book_id,import_row_id;
ROLLBACK;
