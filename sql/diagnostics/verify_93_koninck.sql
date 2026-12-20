DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2759)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2759 AND survivor_book_id=1042)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1042 AND authors='Jean-Marie DE KONINCK; Armel MERCIER'
  AND publication_year IS NOT DISTINCT FROM 1994 AND isbn IS NOT DISTINCT FROM '9782891135009')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1042) IS DISTINCT FROM ARRAY['14ce1cf0-445a-43b8-a5f4-1bab49c54d80','76242af9-dd86-4f09-8a40-d230d92889ac']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=1042) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":1042,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2419
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 93_koninck'; END IF;
END $$;
