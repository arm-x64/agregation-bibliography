DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2842)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2842 AND survivor_book_id=836)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=836 AND authors='Odile PAPINI; Jacques WOLFMANN'
  AND publication_year IS NOT DISTINCT FROM 1996 AND isbn IS NOT DISTINCT FROM '9783540602262')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=836) IS DISTINCT FROM ARRAY['12ef8a15-4452-460b-bf47-ae821798a176','ab2a2151-5cea-4936-9ce1-911836af3bc0']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=836) IS DISTINCT FROM '[{"url":null,"note":null,"copies":2,"book_id":836,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2436
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 76_papini'; END IF;
END $$;
