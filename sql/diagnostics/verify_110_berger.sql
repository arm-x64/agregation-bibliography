DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2584)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2584 AND survivor_book_id=509)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=509 AND authors='Marcel BERGER'
  AND publication_year IS NOT DISTINCT FROM 1990 AND isbn IS NOT DISTINCT FROM '9782091917313')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=509) IS DISTINCT FROM ARRAY['380c6d22-0175-40b9-b9ad-0adfc6f20d98','39972838-4882-4484-9900-96d405e1261d']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=509) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":509,"checked_on":null,"location_id":1}]'::jsonb

 OR (SELECT count(*) FROM book_record)<>2402
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 110_berger'; END IF;
END $$;
