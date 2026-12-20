DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2900)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2900 AND survivor_book_id=920)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=920 AND publisher='SMF'
  AND publication_year IS NOT DISTINCT FROM 1995 AND isbn IS NOT DISTINCT FROM '2856290329')
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=920)
  IS DISTINCT FROM ARRAY[933]::bigint[]
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=920)
  IS DISTINCT FROM ARRAY['da8e55dd-b0e4-400b-9723-0bfc4c9322f0','f2eb8a62-5227-4599-b6f9-85830317e621']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=920)
  IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":920,"checked_on":null,"location_id":1}]'::jsonb
 OR (SELECT count(*) FROM book_record)<>2370
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 133_tenenbaum'; END IF;
END $$;
