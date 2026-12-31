DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2332 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2868))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2868) AND survivor_book_id=882)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=882 AND title='Analyse matricielle — Cours et exercices résolus' AND publication_year=1999 AND authors='Jean-Étienne ROMBALDI' AND publisher='EDP Sciences' AND isbn IS NULL AND edition_label='1re édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id DESC) FROM book_source WHERE book_id=882)
 IS DISTINCT FROM ARRAY['ff6dde8f-e62c-4252-a4e6-56ba56ad33b8','fce5b463-a440-4288-9b3a-358a9d60a594']::uuid[]
 OR NOT EXISTS(SELECT FROM book WHERE book_id=994 AND title='Analyse matricielle — Cours et exercices résolus' AND authors='Jean-Étienne ROMBALDI' AND publisher='EDP Sciences' AND publication_year=2019 AND edition_label='2e édition' AND isbn IS NULL)
 OR EXISTS(SELECT FROM book_availability WHERE book_id=994)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=994) IS DISTINCT FROM ARRAY['4b56ac16-d4ea-414b-a89d-595bb715657d','64b704a3-2adb-4ee5-b6f7-c736113e8f47','e64f1375-7e69-4769-99d7-7ef5eca22d5e']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=882 AND copies=2 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Rombaldi mismatch'; END IF;
END $$;
