DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2758)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2758 AND survivor_book_id=743)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=743 AND authors='Andreï KOLMOGOROV; Sergueï FOMINE'
  AND publication_year IS NOT DISTINCT FROM 1994 AND isbn IS NOT DISTINCT FROM '9782729894641')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=743) IS DISTINCT FROM ARRAY['5c847261-a3df-4be4-afdd-8f00733f1a0b','f6ec3ea9-0aca-4a60-a86c-3915ee7ff254']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=743) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":743,"checked_on":null,"location_id":1}]'::jsonb

 OR (SELECT count(*) FROM book_record)<>2410
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 102_kolmogorov'; END IF;
END $$;
