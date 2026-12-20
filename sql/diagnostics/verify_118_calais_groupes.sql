DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2608)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2608 AND survivor_book_id=1035)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1035 AND authors='Josette CALAIS'
  AND publisher='PUF' AND publication_year IS NULL AND isbn='9782130384656')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1035)
  IS DISTINCT FROM ARRAY['e48d1dae-3b4e-4ebc-a19c-d95694de6014','f9ba047f-ca31-463f-b463-c365d3136a7c']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=1035) IS DISTINCT FROM 1::bigint
 OR NOT EXISTS(SELECT FROM book_source WHERE book_id=1034 AND import_row_id='f9ba047f-ca31-463f-b463-c365d3136a7c')
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1034 AND isbn='9782130523529')
 OR (SELECT count(*) FROM book_record)<>2394
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 118_calais_groupes'; END IF;
END $$;
