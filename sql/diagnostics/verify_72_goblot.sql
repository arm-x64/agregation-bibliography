DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2706)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2706 AND survivor_book_id=683)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=683 AND authors='Rémi GOBLOT'
  AND publication_year IS NOT DISTINCT FROM 1998 AND isbn IS NOT DISTINCT FROM '9782225831492')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=683) IS DISTINCT FROM ARRAY['7ce278e0-05e0-433e-bb5c-b59b0859431a','9275466c-dfdb-414f-a9f0-752d01340fc6']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=683) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":683,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2440
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 72_goblot'; END IF;
END $$;
