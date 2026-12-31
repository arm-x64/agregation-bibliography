DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2312 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2923))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2923) AND survivor_book_id=1086)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1086 AND lower(title)='generatingfunctionology' AND publication_year=1994 AND authors='Herbert S. WILF' AND publisher='Academic Press' AND isbn IS NULL AND edition_label='2e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1086)
 IS DISTINCT FROM ARRAY['18f82328-5d90-45f2-a40f-9938f553a02b','b720be42-1ed5-470d-934e-faa846988e38','c2a29196-03ee-451a-bf9a-ec7e7818b2d7']::uuid[]
 OR NOT EXISTS(SELECT FROM book_source WHERE book_id=1085 AND import_row_id='18f82328-5d90-45f2-a40f-9938f553a02b')
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=1086 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Wilf mismatch'; END IF;
END $$;
