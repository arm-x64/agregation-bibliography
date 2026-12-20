DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2677)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2677 AND survivor_book_id=644)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=644 AND publisher='MIR' AND publication_year IS NULL AND isbn IS NULL)
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=644)
  IS DISTINCT FROM ARRAY[1026,1027]::bigint[]
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=644)
  IS DISTINCT FROM ARRAY['b08453f8-164b-4ea5-a7ce-32db99ea7ef2','cca26236-7745-4c9c-83cd-7fbc1d998d3f']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=644) IS DISTINCT FROM 3::bigint
 OR (SELECT count(*) FROM book_record)<>2388
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 124_faddeev_sominskii'; END IF;
END $$;
