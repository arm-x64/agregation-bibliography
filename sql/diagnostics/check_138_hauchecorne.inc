DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=715)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=715 AND survivor_book_id=1014)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1014 AND publication_year=2007 AND isbn='9782729834180' AND edition_label='2e édition')
 OR NOT EXISTS(SELECT FROM book JOIN book_source USING(book_id) WHERE book_id=3149 AND publication_year=1988 AND import_row_id='a86b26cf-d3cb-4834-9b07-8215e1cc0305')
 OR (SELECT count(*) FROM book_source WHERE book_id=1014)<>11
 OR NOT EXISTS(SELECT FROM book_source WHERE book_id=1014 AND import_row_id='3f00eb7e-9f06-443a-9818-c412e1cceba2')
 OR (SELECT jsonb_agg(to_jsonb(h)) FROM book_availability h WHERE book_id=1014)
 IS DISTINCT FROM '[{"url":null,"note":null,"copies":2,"book_id":1014,"checked_on":null,"location_id":1}]'::jsonb
 OR (SELECT count(*) FROM book_record)<>2368 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Hauchecorne verification failed'; END IF;
END $$;
