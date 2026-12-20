DO $$
BEGIN
 IF NOT EXISTS (SELECT FROM book WHERE book_id=1129 AND publication_year=1977 AND isbn IS NULL)
 OR NOT EXISTS (SELECT FROM book WHERE book_id=509 AND publication_year=1990 AND isbn='9782091917313')
 OR (SELECT count(*) FROM book_source WHERE book_id=509)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id=1129)<>3
 OR NOT EXISTS (SELECT FROM book_source WHERE book_id=1129 AND import_row_id='75d3a0e0-c6ed-42e4-81b5-741468e8df20')
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=509) IS DISTINCT FROM ARRAY[1]
 OR EXISTS (SELECT FROM book_availability WHERE book_id=1129)
 THEN RAISE EXCEPTION 'Berger edition or source mismatch'; END IF;
END $$;
SELECT book_id, publication_year FROM book WHERE book_id IN (509,1129);
