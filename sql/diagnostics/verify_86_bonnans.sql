DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2593)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2593 AND survivor_book_id=526)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=526 AND authors='Frédéric BONNANS; Jean-Charles GILBERT; Claude LEMARÉCHAL; Claudia SAGASTIZÁBAL'
  AND publication_year IS NOT DISTINCT FROM 1997 AND isbn IS NOT DISTINCT FROM '9783540631835')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=526) IS DISTINCT FROM ARRAY['572e4f72-2017-4207-a2fd-be4fd17eba0c','d91c5493-3b6f-489c-a2b6-d59a2dca26b3']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=526) IS DISTINCT FROM '[{"url":null,"note":null,"copies":2,"book_id":526,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2426
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 86_bonnans'; END IF;
END $$;
