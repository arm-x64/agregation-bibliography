DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=519)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=519 AND survivor_book_id=2220)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2220 AND publication_year=1995 AND authors='Patrick BILLINGSLEY' AND edition_label='3rd edition')
 OR (SELECT count(*) FROM book_source WHERE book_id=2220)<>5
 OR NOT EXISTS(SELECT FROM book_source WHERE book_id=2220 AND import_row_id='604eb2b8-fd20-482b-abe5-a499bf1fde38')
 OR (SELECT jsonb_agg(to_jsonb(h)) FROM book_availability h WHERE book_id=2220)
 IS DISTINCT FROM '[{"url":null,"note":null,"copies":2,"book_id":2220,"checked_on":null,"location_id":1}]'::jsonb
 OR NOT EXISTS(SELECT FROM book WHERE book_id=3001 AND publication_year=2012 AND edition_label='Anniversary edition')
 OR (SELECT count(*) FROM book_source WHERE book_id=3001)<>1
 OR (SELECT count(*) FROM book_record)<>2364 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Billingsley verification failed'; END IF;
END $$;
