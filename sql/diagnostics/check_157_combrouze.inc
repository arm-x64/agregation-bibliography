DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2629)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2629 AND survivor_book_id=589)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=589 AND publication_year=1993 AND authors='Alain COMBROUZE' AND isbn IS NULL AND volume='1' AND edition_label IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=589)
 IS DISTINCT FROM ARRAY['95dec699-844a-4735-947f-14d068c779fa','a42a1251-f939-427b-bc3b-5a7dfce59c78']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=589) IS DISTINCT FROM ARRAY[1]
 OR (SELECT count(*) FROM book_record)<>2356 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Combrouze verification failed'; END IF;
END $$;
