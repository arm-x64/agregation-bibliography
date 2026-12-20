DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=1494)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=1494 AND survivor_book_id=1040)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1040 AND authors='Clément DE SEGUINS PAZZIS'
  AND publication_year IS NOT DISTINCT FROM 2011 AND isbn IS NOT DISTINCT FROM '9782916352190')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1040) IS DISTINCT FROM ARRAY['a877c335-8f8b-4bf6-a34e-741914ac3701','c364c85e-d79a-48dc-a675-854939a62711']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=1040) IS DISTINCT FROM '[{"url":null,"note":null,"copies":3,"book_id":1040,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2429
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 83_pazzis'; END IF;
END $$;
