DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2792)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2792 AND survivor_book_id=779)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=779 AND authors='Léonce LESIEUR; Yves MEYER; Claude JOULAIN; Jean LEFEBVRE'
  AND publication_year IS NOT DISTINCT FROM 1977 AND isbn IS NOT DISTINCT FROM '9782200210397')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=779) IS DISTINCT FROM ARRAY['0361c7ff-e2bc-4ef6-a625-1c6e16abf667','67af7404-e19f-4420-a26c-54c10da7d446']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=779) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":779,"checked_on":null,"location_id":1}]'::jsonb

 OR (SELECT count(*) FROM book_record)<>2400
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 112_lesieur'; END IF;
END $$;
