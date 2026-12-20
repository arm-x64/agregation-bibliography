DO $$
BEGIN
 IF NOT EXISTS (SELECT FROM book WHERE book_id=607 AND publication_year=2008 AND isbn='9782842251277')
 OR NOT EXISTS (SELECT FROM book WHERE book_id=1970 AND publication_year=1997 AND isbn='2842250001')
 OR (SELECT count(*) FROM book_source WHERE book_id=1970)<>4
 OR (SELECT array_agg(import_row_id) FROM book_source WHERE book_id=607)
 IS DISTINCT FROM ARRAY['61d56b57-b5d1-42fe-b00f-253f8b171777']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=607) IS DISTINCT FROM ARRAY[5]
 THEN RAISE EXCEPTION 'Demazure edition or source mismatch'; END IF;
END $$;
SELECT book_id, publication_year, isbn FROM book WHERE book_id IN (607,1970);
