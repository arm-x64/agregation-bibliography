DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2773)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2773 AND survivor_book_id=762)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=762 AND authors='Peter D. LAX'
  AND publication_year IS NOT DISTINCT FROM 1997 AND isbn IS NOT DISTINCT FROM '0471111112')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=762) IS DISTINCT FROM ARRAY['18e5d94e-f460-4db5-825c-f4df23143e7e','8f6407c1-fabf-4bb6-a622-38a72ebde916']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=762) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":762,"checked_on":null,"location_id":1}]'::jsonb

 OR (SELECT count(*) FROM book_record)<>2409
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 103_lax'; END IF;
END $$;
