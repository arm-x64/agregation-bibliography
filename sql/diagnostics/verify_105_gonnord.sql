DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2713)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2713 AND survivor_book_id=3031)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=3031 AND authors='Stéphane GONNORD; Nicolas TOSEL'
  AND publication_year IS NOT DISTINCT FROM 1998 AND isbn IS NOT DISTINCT FROM '9782729858520')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=3031) IS DISTINCT FROM ARRAY['21545db5-2797-47f3-9318-8291dcbcd4cd','81bb86cb-0ba9-43f4-bbc4-20b769d1ba97']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=3031) IS DISTINCT FROM NULL::jsonb

 OR (SELECT count(*) FROM book_record)<>2407
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 105_gonnord'; END IF;
END $$;
