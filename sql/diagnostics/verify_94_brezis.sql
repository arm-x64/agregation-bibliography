DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=1358)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=1358 AND survivor_book_id=538)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=538 AND authors='Haïm BRÉZIS'
  AND publication_year IS NOT DISTINCT FROM 1983 AND isbn IS NOT DISTINCT FROM '9782225771989')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=538) IS DISTINCT FROM ARRAY['2b22225a-cf62-4606-b9e5-833833e4ca16','45feee51-fc2f-41e3-a6af-379bce3649cc','5d7689f8-55cb-4e83-9b46-fe787c65336e','80d9ad85-343a-4125-9a06-bb1744a343a5','9ef2fa7d-3fbf-40ec-9127-ebea0fb9907c','aa18ed72-d20a-4dfa-8cfa-6429a5fc52c7','c670928f-18cb-47e5-b4d6-dd14c81cc5fe','e8bc86db-85f3-4b6f-ae46-fdf4839ebd96']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=538) IS DISTINCT FROM '[{"url":null,"note":null,"copies":4,"book_id":538,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2418
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 94_brezis'; END IF;
END $$;
