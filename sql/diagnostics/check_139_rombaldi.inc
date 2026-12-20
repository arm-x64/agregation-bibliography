DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=883)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=883 AND survivor_book_id=1020)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1020 AND publication_year=2019 AND isbn='2759823393' AND edition_label='2e édition')
 OR (SELECT count(*) FROM book_source WHERE book_id=1020)<>6
 OR NOT EXISTS(SELECT FROM book_source WHERE book_id=1020 AND import_row_id='99a8459c-12e9-4391-af62-2aa253e854fc')
 OR (SELECT jsonb_agg(to_jsonb(h)) FROM book_availability h WHERE book_id=1020)
 IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":1020,"checked_on":null,"location_id":1}]'::jsonb
 OR (SELECT count(*) FROM book_record)<>2367 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Rombaldi verification failed'; END IF;
END $$;
