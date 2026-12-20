DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2572)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2572 AND survivor_book_id=2049)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2049 AND authors='Philippe BARBE; Michel LEDOUX'
  AND publication_year IS NOT DISTINCT FROM 1998 AND isbn IS NOT DISTINCT FROM '2701121310')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=2049) IS DISTINCT FROM ARRAY['47bc0cea-7e07-4298-971f-baac752d1ce8','838c37ed-97a6-4a71-b987-db6d7091fa0b','e95b8ce4-e0de-4392-9597-94e80d81f102']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=2049) IS NOT NULL

 OR (SELECT count(*) FROM book_record)<>2416
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 96_barbe'; END IF;
END $$;
