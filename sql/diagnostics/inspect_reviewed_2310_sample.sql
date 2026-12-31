BEGIN READ ONLY;
SELECT book_id, title, authors, isbn, publication_year, notes FROM book WHERE book_id IN (547, 548, 1102, 2237) ORDER BY book_id;
SELECT s.book_id, s.import_row_id, i.raw_data FROM book_source s JOIN import_row i USING (import_row_id) WHERE s.book_id IN (547, 548, 1102, 2237) ORDER BY s.book_id, s.import_row_id;
SELECT * FROM book_availability WHERE book_id IN (547, 548, 1102, 2237) ORDER BY book_id, location_id;
ROLLBACK;