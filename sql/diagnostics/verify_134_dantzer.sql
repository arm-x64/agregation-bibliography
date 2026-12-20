DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2056)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2056 AND survivor_book_id=597)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=597 AND publisher='Vuibert'
  AND publication_year IS NOT DISTINCT FROM 2007 AND isbn IS NOT DISTINCT FROM '9782711740260')
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=597)
  IS DISTINCT FROM ARRAY[246]::bigint[]
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=597)
  IS DISTINCT FROM ARRAY['df164d35-dd20-403c-92a7-59fa71f10af3','df83c830-822d-4923-9a7b-caab71ff5ef4']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=597)
  IS DISTINCT FROM '[{"url":null,"note":null,"copies":3,"book_id":597,"checked_on":null,"location_id":1}]'::jsonb
 OR (SELECT count(*) FROM book_record)<>2369
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 134_dantzer'; END IF;
END $$;
