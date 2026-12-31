DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2646)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2646 AND survivor_book_id=602)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=602 AND publication_year=1981 AND authors='René DEHEUVELS' AND isbn IS NULL AND edition_label='3e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=602)
 IS DISTINCT FROM ARRAY['d9248a00-c5b3-4b46-a706-0f4c4f0ec939','e2bf481d-5cd3-4f31-b074-430228dab234']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=602) IS DISTINCT FROM ARRAY[3]
 OR (SELECT count(*) FROM book_record)<>2352 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Deheuvels verification failed'; END IF;
END $$;
