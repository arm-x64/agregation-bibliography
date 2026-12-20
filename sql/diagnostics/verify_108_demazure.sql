DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2652)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2652 AND survivor_book_id=1970)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1970 AND authors='Michel DEMAZURE'
  AND publication_year IS NOT DISTINCT FROM 1997 AND isbn IS NOT DISTINCT FROM '2842250001')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1970) IS DISTINCT FROM ARRAY['1767f341-d1ae-440a-b3a7-3607382e13ac','72180689-b175-4173-953c-ed0928cb5f07','a69f4d62-b244-4841-bc81-9c39cb427128','b559b9b0-0344-4c89-9cd5-9ae0f17278ed']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=1970) IS DISTINCT FROM NULL::jsonb

 OR (SELECT count(*) FROM book_record)<>2404
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 108_demazure'; END IF;
END $$;
