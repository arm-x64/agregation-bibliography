DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2771)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2771 AND survivor_book_id=759)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=759 AND authors='Guy LAVILLE'
  AND publication_year IS NOT DISTINCT FROM 2004 AND isbn IS NOT DISTINCT FROM '9782729818562')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=759) IS DISTINCT FROM ARRAY['711a1368-0041-4393-b481-4851c6604e26','9414b38e-3341-4e8a-8234-7a731d0141ba']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=759) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":759,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2438
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 74_laville'; END IF;
END $$;
