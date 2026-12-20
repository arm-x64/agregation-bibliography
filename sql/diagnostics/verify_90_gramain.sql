DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2440)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2440 AND survivor_book_id=703)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=703 AND authors='André GRAMAIN'
  AND publication_year IS NOT DISTINCT FROM 1997 AND isbn IS NOT DISTINCT FROM '9782705663339')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=703) IS DISTINCT FROM ARRAY['30ce4fe0-5278-4a70-844a-0d138bff43fd','4404417e-dab8-4538-bcda-720c7a6881ee','d0035307-589c-4bf7-a166-adf23e3ac980','dd44c67a-1039-4ef6-a94c-ee4e74c5fc04']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=703) IS DISTINCT FROM '[{"url":null,"note":null,"copies":2,"book_id":703,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2422
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 90_gramain'; END IF;
END $$;
