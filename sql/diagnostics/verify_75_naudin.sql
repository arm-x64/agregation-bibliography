DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2835)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2835 AND survivor_book_id=827)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=827 AND authors='Patrice NAUDIN; Claude QUITTÉ'
  AND publication_year IS NOT DISTINCT FROM 1992 AND isbn IS NOT DISTINCT FROM '9782225827037')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=827) IS DISTINCT FROM ARRAY['40c17c03-6e5d-4c5e-a95e-6500f2d536b7','880c479a-a226-478b-ab72-ea59f5f17354']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=827) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":827,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2437
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 75_naudin'; END IF;
END $$;
