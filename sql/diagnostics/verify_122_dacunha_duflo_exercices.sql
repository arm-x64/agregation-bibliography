DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2641)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2641 AND survivor_book_id=1039)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1039 AND publication_year=1982 AND isbn='9782225779022')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1039)
  IS DISTINCT FROM ARRAY['6334bedc-ad12-4253-b142-69d9ffd27ca9','fa2db4e5-959a-49f4-bac5-ee6c0c170089']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=1039) IS DISTINCT FROM 1::bigint
 OR NOT EXISTS(SELECT FROM book_source WHERE book_id=1038 AND import_row_id='6334bedc-ad12-4253-b142-69d9ffd27ca9')
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1038 AND publication_year=1982 AND isbn='9782225745478')
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=1038) IS DISTINCT FROM 2::bigint
 OR (SELECT count(*) FROM book_record)<>2390
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for Dacunha-Castelle–Duflo exercises'; END IF;
END $$;
