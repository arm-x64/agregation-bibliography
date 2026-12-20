DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2877)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2877 AND survivor_book_id=902)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=902 AND authors='Marie-Claude SARMANT; Thérèse MERLIER; Philippe PILIBOSSIAN; Sleiman YAMMINE'
  AND publication_year IS NOT DISTINCT FROM 1998 AND isbn IS NOT DISTINCT FROM '9782729898519')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=902) IS DISTINCT FROM ARRAY['73a03948-7c76-46d3-a3ed-f62c50b3d406','a0da685c-3dc2-479c-b228-c7847f3521e6','c62197a7-7376-40bc-a0a5-db05d0f81002']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=902) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":902,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2431
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 81_sarmant'; END IF;
END $$;
