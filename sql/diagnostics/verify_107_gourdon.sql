DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=3028)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=3028 AND survivor_book_id=2720)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2720 AND authors='Xavier GOURDON'
  AND publication_year IS NOT DISTINCT FROM 1998 AND isbn IS NOT DISTINCT FROM NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=2720) IS DISTINCT FROM ARRAY['35b0f1f7-4959-48ea-ad56-a43b18a52dce','385248f5-a470-4ad2-b961-8541d0da57d4','d7eef3cf-4763-40e2-87e0-952600a4a86d']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=2720) IS DISTINCT FROM NULL::jsonb

 OR (SELECT count(*) FROM book_record)<>2405
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 107_gourdon'; END IF;
END $$;
