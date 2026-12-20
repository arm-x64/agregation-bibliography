DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2739)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2739 AND survivor_book_id=716)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=716 AND authors='Paul-Louis HENNEQUIN; Albert TORTRAT'
  AND publication_year IS NOT DISTINCT FROM 1965 AND isbn IS NOT DISTINCT FROM NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=716) IS DISTINCT FROM ARRAY['06fc9778-4286-4284-93ed-3a80e02cded0','cfac1b20-6ec9-4323-a388-cc15a505d44b']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=716) IS DISTINCT FROM '[{"url":null,"note":null,"copies":2,"book_id":716,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2433
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 79_hennequin'; END IF;
END $$;
