DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM book WHERE book_id=483 AND publication_year=2011)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2560 AND publication_year=1991)
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (483,2560))
 IS DISTINCT FROM ARRAY['041bc817-d81e-43c0-904f-6a8894309cea','d13d7aa0-3117-492f-9726-dec188a74d5d']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id=483)<>1
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=483) IS DISTINCT FROM ARRAY[2]
 OR EXISTS(SELECT FROM book_availability WHERE book_id=2560)
 THEN RAISE EXCEPTION 'Artin verification failed'; END IF;
END $$;
SELECT book_id,publication_year FROM book WHERE book_id IN (483,2560);
