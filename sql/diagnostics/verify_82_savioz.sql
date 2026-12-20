DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2880)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2880 AND survivor_book_id=904)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=904 AND authors='Jean-Charles SAVIOZ'
  AND publication_year IS NOT DISTINCT FROM 2003 AND isbn IS NOT DISTINCT FROM '9782711789849')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=904) IS DISTINCT FROM ARRAY['6f478ae4-2fbb-4a72-b013-682f2b5ee1ea','79029b78-ed54-4999-9025-f68c348f3c48']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=904) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":904,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2430
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 82_savioz'; END IF;
END $$;
