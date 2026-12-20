DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=3088)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=3088 AND survivor_book_id=840)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=840 AND authors='Daniel PERRIN'
  AND publisher='ENSJF' AND publication_year=1981 AND isbn IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=840)
  IS DISTINCT FROM ARRAY['0ab857af-0ab9-4457-a07d-aef0ec82e39b','83387523-04fe-4fad-b40b-45350cd19bca']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=840) IS DISTINCT FROM 2::bigint
 OR (SELECT count(*) FROM book_record)<>2395
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 117_perrin_ensjf'; END IF;
END $$;
