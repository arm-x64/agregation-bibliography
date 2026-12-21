DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM book WHERE book_id=494 AND publication_year=2007)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2577 AND publication_year=2002)
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (494,2577))
 IS DISTINCT FROM ARRAY['76bd0765-fca1-49de-a25e-968983f2facd','07a71ee2-5515-4320-b92b-f2530b806acf']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id=494)<>1
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=494) IS DISTINCT FROM ARRAY[1]
 OR EXISTS(SELECT FROM book_availability WHERE book_id=2577)
 THEN RAISE EXCEPTION 'Bauer verification failed'; END IF;
END $$;
SELECT book_id,publication_year FROM book WHERE book_id IN (494,2577);
