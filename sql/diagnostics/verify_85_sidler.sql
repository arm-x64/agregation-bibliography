DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2891)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2891 AND survivor_book_id=1069)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1069 AND authors='Jean-Claude SIDLER'
  AND publication_year IS NOT DISTINCT FROM 2000 AND isbn IS NOT DISTINCT FROM '9782100052349')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1069) IS DISTINCT FROM ARRAY['9d20dcb7-c656-4502-a225-73c4aa2e72de','e21ec1e2-e155-4e4a-9408-ed7ff8a081a8']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=1069) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":1069,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2427
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 85_sidler'; END IF;
END $$;
