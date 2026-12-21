DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2615)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2615 AND survivor_book_id=563)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=563 AND publication_year=1996 AND authors='Kenneth R. CASTLEMAN' AND isbn IS NULL AND edition_label IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=563)
 IS DISTINCT FROM ARRAY['0b4aab57-8b0b-474e-8c05-3d017df5b65b','a141b788-34f4-45c5-b140-4345c578eb55']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=563) IS DISTINCT FROM ARRAY[1]
 OR (SELECT count(*) FROM book_record)<>2358 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Castleman verification failed'; END IF;
END $$;
