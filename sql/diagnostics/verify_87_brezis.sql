DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2600)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2600 AND survivor_book_id=538)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=538 AND authors='Haïm BRÉZIS'
  AND publication_year IS NOT DISTINCT FROM 1983 AND isbn IS NOT DISTINCT FROM '9782225771989')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=538) IS DISTINCT FROM ARRAY['aa18ed72-d20a-4dfa-8cfa-6429a5fc52c7','e8bc86db-85f3-4b6f-ae46-fdf4839ebd96']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=538) IS DISTINCT FROM '[{"url":null,"note":null,"copies":4,"book_id":538,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2425
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 87_brezis'; END IF;
END $$;
