DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2743)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2743 AND survivor_book_id=720)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=720 AND authors='Michel HERVÉ'
  AND publication_year IS NOT DISTINCT FROM 1982 AND isbn IS NOT DISTINCT FROM NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=720) IS DISTINCT FROM ARRAY['16c2e94f-5d5f-4826-b216-8e28adb3cf2a','b1af8ca2-d700-4029-80ba-024ec2282653']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=720) IS DISTINCT FROM '[{"url":null,"note":null,"copies":4,"book_id":720,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2432
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 80_herve'; END IF;
END $$;
