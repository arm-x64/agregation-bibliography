DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2606)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2606 AND survivor_book_id=544)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=544 AND publication_year=1965 AND authors='Henri CABANNES' AND isbn IS NULL AND edition_label='2e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=544)
 IS DISTINCT FROM ARRAY['99bf595f-9fec-47b3-8ca6-9ba1c27ba285','d8290a01-07fb-43af-b230-40e04f3a9c0e']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=544) IS DISTINCT FROM ARRAY[2]
 OR (SELECT count(*) FROM book_record)<>2361 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Cabannes verification failed'; END IF;
END $$;
