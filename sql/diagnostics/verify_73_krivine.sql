DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2764)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2764 AND survivor_book_id=748)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=748 AND authors='Hubert KRIVINE'
  AND publication_year IS NOT DISTINCT FROM 2003 AND isbn IS NOT DISTINCT FROM '9782842250379')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=748) IS DISTINCT FROM ARRAY['30269362-a463-447c-85c3-e623a6471caa','f067de01-c9b2-4db1-bafa-ffdd425d86c6']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=748) IS DISTINCT FROM '[{"url":null,"note":null,"copies":2,"book_id":748,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2439
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 73_krivine'; END IF;
END $$;
