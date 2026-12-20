DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2852)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2852 AND survivor_book_id=857)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=857 AND publisher='International Student Edition'
  AND publication_year IS NOT DISTINCT FROM NULL AND isbn IS NOT DISTINCT FROM NULL)
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=857)
  IS DISTINCT FROM ARRAY[771,768]::bigint[]
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=857)
  IS DISTINCT FROM ARRAY['65b62946-4fbf-4521-910b-0cca73b246b0','def1a328-2c51-4e68-8c2c-be49501dd5d1']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=857)
  IS DISTINCT FROM '[{"url":null,"note":null,"copies":3,"book_id":857,"checked_on":null,"location_id":1}]'::jsonb
 OR (SELECT count(*) FROM book_record)<>2372
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 131_ralston'; END IF;
END $$;
