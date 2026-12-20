SELECT s.book_id,c.source_filename,c.source_row_number,r.raw_data FROM book_source s JOIN import_book_candidate c USING(import_row_id) JOIN import_row r USING(import_row_id)
WHERE s.book_id=138 OR (c.source_filename='agreg-maths.fr__livres.csv' AND c.source_row_number=137) ORDER BY s.book_id;
SELECT (SELECT count(*) FROM book_availability WHERE book_id=138) AS holdings,(SELECT count(*) FROM dependency WHERE book_id=138 OR prerequisite_id=138) AS deps,(SELECT count(*) FROM book_author WHERE book_id=138) AS authors;
SELECT conrelid::regclass,conname,confdeltype FROM pg_constraint WHERE contype='f' AND confrelid='book_record'::regclass;
