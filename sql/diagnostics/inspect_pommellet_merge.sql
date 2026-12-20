SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn,b.volume,b.subtitle,b.notes
FROM book b WHERE b.book_id IN (847,1344,2850) OR regexp_replace(coalesce(b.isbn,''),'[^0-9X]','','g') IN ('2729894160','9782729894160') ORDER BY b.book_id;
SELECT * FROM book_author WHERE book_id IN (847,1344,2850) ORDER BY book_id,position;
SELECT s.book_id,count(*) AS sources FROM book_source s WHERE s.book_id IN (847,1344,2850) GROUP BY s.book_id ORDER BY s.book_id;
SELECT count(*) AS shared_sources FROM book_source a JOIN book_source b USING(import_row_id) WHERE a.book_id=1373 AND b.book_id=2879;
SELECT * FROM book_availability WHERE book_id IN (847,1344,2850) ORDER BY book_id,location_id;
SELECT * FROM dependency WHERE book_id IN (847,1344,2850) OR prerequisite_id IN (847,1344,2850) ORDER BY book_id,prerequisite_id;
SELECT s.book_id,s.import_row_id,r.raw_data AS original_citation
FROM book_source s JOIN import_row r USING(import_row_id)
WHERE s.book_id IN (847,1344,2850) ORDER BY s.book_id,s.import_row_id;
