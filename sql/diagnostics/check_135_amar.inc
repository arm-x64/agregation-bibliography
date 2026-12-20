DO $$
BEGIN
 IF NOT EXISTS (SELECT FROM book WHERE book_id=453 AND publication_year=2020 AND isbn='9782842252670')
 OR NOT EXISTS (SELECT FROM book WHERE book_id=2994 AND publication_year=2004 AND isbn='9782842250522')
 OR (SELECT count(*) FROM book_source WHERE book_id=2994)<>8
 OR (SELECT array_agg(import_row_id) FROM book_source WHERE book_id=453)
 IS DISTINCT FROM ARRAY['0d4ceed9-2d32-44e4-aee0-3bc814581703']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=453) IS DISTINCT FROM ARRAY[2]
 THEN RAISE EXCEPTION 'Amar edition or source mismatch'; END IF;
END $$;
SELECT book_id, publication_year, isbn FROM book WHERE book_id IN (453,2994);
