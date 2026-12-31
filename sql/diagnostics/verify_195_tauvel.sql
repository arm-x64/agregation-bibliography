DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2327 OR EXISTS(SELECT FROM book_record WHERE book_id=2896)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2896 AND survivor_book_id=2505)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2505 AND publication_year=1995 AND edition_label IS NULL
 AND authors='Patrice TAUVEL' AND isbn IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=2505)
 IS DISTINCT FROM ARRAY['d3a4497c-e1a1-4e6c-814f-a873d26b2f57','fe908e9b-b6be-4e3a-b4e6-37cb3c1c0521']::uuid[]
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Tauvel mismatch'; END IF;
END $$;
