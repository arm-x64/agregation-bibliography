DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2571)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2571 AND survivor_book_id=2407)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2407 AND authors='Jacques BARANGER'
  AND publication_year IS NOT DISTINCT FROM 1991 AND isbn IS NOT DISTINCT FROM '2705660933')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=2407) IS DISTINCT FROM ARRAY['6b3e0bc0-efd6-4521-a298-c5c83ca51798','6ca04688-f233-45b8-8321-612ab4ac1f91']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=2407) IS DISTINCT FROM NULL::jsonb

 OR (SELECT count(*) FROM book_record)<>2408
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 104_baranger'; END IF;
END $$;
