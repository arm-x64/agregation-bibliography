DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2660)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2660 AND survivor_book_id=615)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=615 AND publication_year=1968 AND authors='Jean DIEUDONNÉ' AND isbn IS NULL AND edition_label='3e édition corrigée et augmentée')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=615)
 IS DISTINCT FROM ARRAY['4e306cc5-fdb7-4bf6-bf85-d218e8c48461','fcafe315-45a8-49e0-a04b-9262eadc379a']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=615) IS DISTINCT FROM ARRAY[4]
 OR (SELECT count(*) FROM book_record)<>2351 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Dieudonne verification failed'; END IF;
END $$;
