DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM book WHERE book_id=486 AND publication_year=2012)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=963 AND publication_year=2020 AND edition_label='2e édition')
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (486,963))
 IS DISTINCT FROM ARRAY['b8eb810e-7745-4936-8daa-e728375a5943','371b255e-427d-4187-a540-7bcd772d452a']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id=486)<>1
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=486) IS DISTINCT FROM ARRAY[1]
 OR EXISTS(SELECT FROM book_availability WHERE book_id=963)
 THEN RAISE EXCEPTION 'Bailly verification failed'; END IF;
END $$;
SELECT book_id,publication_year FROM book WHERE book_id IN (486,963);
