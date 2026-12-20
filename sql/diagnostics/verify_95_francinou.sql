DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2692)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2692 AND survivor_book_id=666)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=666 AND authors='Serge FRANCINOU; Hervé GIANELLA'
  AND publication_year IS NOT DISTINCT FROM 1994 AND isbn IS NOT DISTINCT FROM '9782225843662')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=666) IS DISTINCT FROM ARRAY['009073ce-950a-45e4-81fd-79ea3f08a6fc','1058c07c-4027-4368-aae8-efd320f31bf1']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=666) IS DISTINCT FROM '[{"url":null,"note":null,"copies":2,"book_id":666,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2417
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 95_francinou'; END IF;
END $$;
