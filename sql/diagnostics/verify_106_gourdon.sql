DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=3091)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=3091 AND survivor_book_id=2719)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2719 AND authors='Xavier GOURDON'
  AND publication_year IS NOT DISTINCT FROM 1994 AND isbn IS NOT DISTINCT FROM '2729894322')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=2719) IS DISTINCT FROM ARRAY['622a04a1-e5f2-4fe7-afa0-ea4963213f90','639f6ba1-1530-49cb-acba-85524bba0611']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=2719) IS DISTINCT FROM NULL::jsonb

 OR (SELECT count(*) FROM book_record)<>2406
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 106_gourdon'; END IF;
END $$;
