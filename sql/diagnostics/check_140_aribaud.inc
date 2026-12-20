DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM book WHERE book_id=464 AND publication_year=1995)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2548 AND publication_year=1989)
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (464,2548))
 IS DISTINCT FROM ARRAY['5ddec558-a961-476d-ac31-7dcfe306b851','ba0363cb-5608-43b2-9d18-1d2bc72facfa']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id=464)<>1
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=464) IS DISTINCT FROM ARRAY[1]
 OR EXISTS(SELECT FROM book_availability WHERE book_id=2548)
 THEN RAISE EXCEPTION 'Aribaud verification failed'; END IF;
END $$;
SELECT book_id,publication_year FROM book WHERE book_id IN (464,2548);
