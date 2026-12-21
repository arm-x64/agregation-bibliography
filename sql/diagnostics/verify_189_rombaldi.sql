DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2332
 OR (SELECT count(*) FROM book WHERE authors='Jean-Étienne ROMBALDI' AND title LIKE 'Analyse matricielle%'
 AND publication_year=2019 AND edition_label='2e édition'
 AND ((book_id=994 AND isbn IS NULL) OR (book_id=1021 AND isbn='9782759823413')))<>2
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=994)
 IS DISTINCT FROM ARRAY['4b56ac16-d4ea-414b-a89d-595bb715657d','64b704a3-2adb-4ee5-b6f7-c736113e8f47','e64f1375-7e69-4769-99d7-7ef5eca22d5e']::uuid[]
 OR (SELECT array_agg(import_row_id) FROM book_source WHERE book_id=1021)
 IS DISTINCT FROM ARRAY['d5d789bc-0aaa-4e4f-8789-2576a4245349']::uuid[]
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Rombaldi format mismatch'; END IF;
END $$;
