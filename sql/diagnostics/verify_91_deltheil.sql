DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2649)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2649 AND survivor_book_id=604)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=604 AND authors='Robert DELTHEIL; Daniel CAIRE'
  AND publication_year IS NOT DISTINCT FROM 1989 AND isbn IS NOT DISTINCT FROM '2876470500')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=604) IS DISTINCT FROM ARRAY['2168eaed-2016-4728-ba72-359ed034ac4c','3cba851a-0efa-4bc7-bfff-d80a39c822e5','518a1b0e-dc91-42dc-ae1d-dec5e57e5630']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=604) IS DISTINCT FROM '[{"url":null,"note":null,"copies":2,"book_id":604,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2421
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 91_deltheil'; END IF;
END $$;
