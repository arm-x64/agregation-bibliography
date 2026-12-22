DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2324
 OR (SELECT count(*) FROM book WHERE book_id IN (938,997) AND authors='Damien VERGNAUD'
 AND title='Exercices et problèmes de cryptographie' AND publisher='Dunod'
 AND publication_year=2018 AND edition_label='3e édition')<>2
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (938,997))
 IS DISTINCT FROM ARRAY['cbea1ee1-5efd-44c4-a6c5-b88e7ef22c9b','8509f16f-359c-423e-bced-6e6b361fa225']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=938 AND copies=2 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Vergnaud mismatch'; END IF;
END $$;
