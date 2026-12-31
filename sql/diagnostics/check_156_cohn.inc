DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2627)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2627 AND survivor_book_id=583)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=583 AND publication_year=1982 AND authors='Paul M. COHN' AND isbn IS NULL AND edition_label='2e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=583)
 IS DISTINCT FROM ARRAY['20d88c6d-8e8a-4090-99be-1a6dd559a654','beb73950-b0d0-4b76-90ce-eb79dd75bb30']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=583) IS DISTINCT FROM ARRAY[1]
 OR (SELECT count(*) FROM book_record)<>2357 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Cohn verification failed'; END IF;
END $$;
