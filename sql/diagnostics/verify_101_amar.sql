DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2536)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2536 AND survivor_book_id=2994)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2994 AND authors='Éric AMAR; Étienne MATHERON'
  AND publication_year IS NOT DISTINCT FROM 2004 AND isbn IS NOT DISTINCT FROM '9782842250522')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=2994) IS DISTINCT FROM ARRAY['4d5b1719-15c8-4d25-b649-21e5b74e259c','8480676b-1d68-4519-a6a1-963756e96e26','8b19e5c0-9a61-4537-9c5f-6b83f2048cd6','c1457500-51b3-47d0-adfe-83e9c7f4db59','cc8b6bab-db44-484a-9be1-db778d99e011','da0e74a9-b43a-41b6-83c2-19472e890652','e106c1e3-82e5-4d28-8f50-16910dca544b','e6f9710c-658f-4d3a-aa19-87e1da9c9572']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=2994) IS DISTINCT FROM NULL::jsonb

 OR (SELECT count(*) FROM book_record)<>2411
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 101_amar'; END IF;
END $$;
