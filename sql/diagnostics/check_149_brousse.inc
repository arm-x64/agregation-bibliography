DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2602)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2602 AND survivor_book_id=541)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=541 AND publication_year=1968 AND authors='Pierre BROUSSE' AND isbn IS NULL AND edition_label='2e édition revue')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=541)
 IS DISTINCT FROM ARRAY['4adc59e4-a9bd-4190-8352-4a84dbded944','5da85e9b-2f55-4735-97d9-31c40c21a4d3']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=541) IS DISTINCT FROM ARRAY[2]
 OR (SELECT count(*) FROM book_record)<>2362 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Brousse verification failed'; END IF;
END $$;
