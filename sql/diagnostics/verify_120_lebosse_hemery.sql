DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2775)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2775 AND survivor_book_id=765)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=765 AND authors='Camille LEBOSSÉ; Corentin HÉMERY'
  AND publisher='Jacques Gabay' AND publication_year IS NULL AND isbn='9782876470774')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=765)
  IS DISTINCT FROM ARRAY['58e17bee-80db-4c2c-8e5d-3cbd75ea856d','ebd2b036-5ee4-45f5-b9ff-5e1dbed24fa1']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=765) IS DISTINCT FROM 1::bigint
 OR (SELECT count(*) FROM book_record)<>2392
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 120_lebosse_hemery'; END IF;
END $$;
