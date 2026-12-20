DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2862)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2862 AND survivor_book_id=871)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=871 AND authors='Fritz REINHARDT; Heinrich SOEDER'
  AND publication_year IS NOT DISTINCT FROM 1997 AND isbn IS NOT DISTINCT FROM '9782253130130')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=871) IS DISTINCT FROM ARRAY['5fa307b8-62ea-4d3c-9b48-ec6239dcd047','fba8132c-4e01-4913-96eb-43e89654c2aa']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=871) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":871,"checked_on":null,"location_id":1}]'::jsonb

 OR (SELECT count(*) FROM book_record)<>2401
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 111_reinhardt'; END IF;
END $$;
