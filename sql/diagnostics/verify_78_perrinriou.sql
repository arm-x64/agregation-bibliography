DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2846)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2846 AND survivor_book_id=1059)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1059 AND authors='Bernadette PERRIN-RIOU'
  AND publication_year IS NOT DISTINCT FROM 2000 AND isbn IS NOT DISTINCT FROM '9782842250218')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1059) IS DISTINCT FROM ARRAY['090f2055-8f64-4da6-8567-91b4eb537b73','2f8f7653-2ed2-4877-916e-6c72e381d697','65e3dffd-ba70-43dd-b71f-4f10b075c24f']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=1059) IS DISTINCT FROM '[{"url":null,"note":null,"copies":3,"book_id":1059,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2434
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 78_perrinriou'; END IF;
END $$;
