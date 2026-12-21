DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=517)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=517 AND survivor_book_id=1603)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1603 AND publication_year=2004 AND authors='Jean DE BIASI')
 OR (SELECT count(*) FROM book_source WHERE book_id=1603)<>2
 OR NOT EXISTS(SELECT FROM book_source WHERE book_id=1603 AND import_row_id='154d875c-b11b-49a9-912e-5f7273cbaae6')
 OR (SELECT jsonb_agg(to_jsonb(h)) FROM book_availability h WHERE book_id=1603)
 IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":1603,"checked_on":null,"location_id":1}]'::jsonb
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2410 AND publication_year=1998 AND edition_label='2e édition')
 OR (SELECT count(*) FROM book_source WHERE book_id=2410)<>2
 OR (SELECT count(*) FROM book_record)<>2365 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'De Biasi verification failed'; END IF;
END $$;
