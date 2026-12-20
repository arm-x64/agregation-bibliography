DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2867)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2867 AND survivor_book_id=2490)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2490 AND authors='Jean-Étienne ROMBALDI'
  AND publication_year IS NOT DISTINCT FROM 2000 AND isbn IS NOT DISTINCT FROM NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=2490) IS DISTINCT FROM ARRAY['0437ddb9-beaa-4365-9e2c-345ac3ceac35','7ebc9da1-79ae-40e3-aa3c-01ceee9aeb84','d9fc6db5-168e-43d1-b808-a4e93bbe9d2d','fd8a8a42-793a-4b5e-8e06-0adb68bfbd6e']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=2490) IS DISTINCT FROM NULL::jsonb

 OR (SELECT count(*) FROM book_record)<>2403
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 109_rombaldi'; END IF;
END $$;
