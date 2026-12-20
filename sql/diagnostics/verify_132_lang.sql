DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2769)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2769 AND survivor_book_id=756)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=756 AND publisher='Addison Wesley'
  AND publication_year IS NOT DISTINCT FROM 1971 AND isbn IS NOT DISTINCT FROM NULL)
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=756)
  IS DISTINCT FROM ARRAY[542]::bigint[]
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=756)
  IS DISTINCT FROM ARRAY['2a69c892-9063-46c8-b1d1-818ae93014bf','8c1348db-875f-47f8-98ce-0da80f757cd7']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=756)
  IS DISTINCT FROM '[{"url":null,"note":null,"copies":3,"book_id":756,"checked_on":null,"location_id":1}]'::jsonb
 OR (SELECT count(*) FROM book_record)<>2371
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 132_lang'; END IF;
END $$;
