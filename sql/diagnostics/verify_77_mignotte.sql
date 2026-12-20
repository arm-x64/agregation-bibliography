DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2816)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2816 AND survivor_book_id=1055)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1055 AND authors='Maurice MIGNOTTE'
  AND publication_year IS NOT DISTINCT FROM 1989 AND isbn IS NOT DISTINCT FROM '9782130422594')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1055) IS DISTINCT FROM ARRAY['05fef6e1-f66f-417a-9c01-16346cc6b5e7','65a4770d-06bb-425c-b5cc-ccc5f9e83082']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=1055) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":1055,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2435
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 77_mignotte'; END IF;
END $$;
