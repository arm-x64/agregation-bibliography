DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2733)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2733 AND survivor_book_id=1051)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1051 AND authors='Pierre HAMMAD'
  AND publication_year IS NOT DISTINCT FROM 1984 AND isbn IS NOT DISTINCT FROM '9782254857012')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1051) IS DISTINCT FROM ARRAY['04b91e45-606b-425b-be64-fd11a9a65411','e6f1c7cb-3a73-480f-ac20-5022d6f551d4','ff41c004-0b0d-4e75-b55e-b0e106486df9']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=1051) IS DISTINCT FROM '[{"url":null,"note":null,"copies":3,"book_id":1051,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2428
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 84_hammad'; END IF;
END $$;
