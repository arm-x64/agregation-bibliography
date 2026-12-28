BEGIN READ ONLY;
WITH single_credit AS (
 SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn
 FROM book b JOIN book_record r USING(book_id)
 WHERE NOT r.additional_authors AND r.unresolved_authors IS NULL
 AND (SELECT count(*) FROM book_author a WHERE a.book_id=b.book_id)=1
), candidates AS (
 SELECT b.*,i.import_row_id, ib.source_filename,kv.key,kv.value AS raw_credit
 FROM single_credit b JOIN book_source s USING(book_id)
 JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
 CROSS JOIN LATERAL jsonb_each_text(i.raw_data) kv
 WHERE lower(kv.key) IN ('author','authors','auteur','auteurs','auteur(s)','author(s)','auteur(s) (extraction ocr)','auteur / auteurs')
 AND kv.value ~* '(;|,| & | et | and | / |\+|\met al\M)'
)
SELECT count(DISTINCT book_id) AS candidate_records,count(*) AS raw_credit_rows FROM candidates;
WITH single_credit AS (
 SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn
 FROM book b JOIN book_record r USING(book_id)
 WHERE NOT r.additional_authors AND r.unresolved_authors IS NULL
 AND (SELECT count(*) FROM book_author a WHERE a.book_id=b.book_id)=1
), candidates AS (
 SELECT b.*,i.import_row_id, ib.source_filename,kv.key,kv.value AS raw_credit
 FROM single_credit b JOIN book_source s USING(book_id)
 JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id)
 CROSS JOIN LATERAL jsonb_each_text(i.raw_data) kv
 WHERE lower(kv.key) IN ('author','authors','auteur','auteurs','auteur(s)','author(s)','auteur(s) (extraction ocr)','auteur / auteurs')
 AND kv.value ~* '(;|,| & | et | and | / |\+|\met al\M)'
)
SELECT jsonb_build_object('book_id',book_id,'title',title,'authors',authors,'publisher',publisher,'year',publication_year,'edition',edition_label,'isbn',isbn,'raw_credit',raw_credit,'source',source_filename,'raw_id',import_row_id) AS evidence
FROM candidates ORDER BY book_id,import_row_id;
ROLLBACK;
