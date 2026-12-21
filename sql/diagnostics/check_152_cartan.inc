DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM book WHERE book_id=557 AND publication_year=2007)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2610 AND publication_year=1967)
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (557,2610))
 IS DISTINCT FROM ARRAY['16797e4f-9bc0-4110-b480-3b04b137a87d','09430a80-d519-4d3b-9cae-cc97fcb94dc2']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id=557)<>1
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=557) IS DISTINCT FROM ARRAY[4]
 OR EXISTS(SELECT FROM book_availability WHERE book_id=2610)
 THEN RAISE EXCEPTION 'Cartan verification failed'; END IF;
END $$;
SELECT book_id,publication_year FROM book WHERE book_id IN (557,2610);
