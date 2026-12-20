DO $$
BEGIN
 IF EXISTS (SELECT 1 FROM book_record WHERE book_id IN (2907))
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=930 AND authors='Jean TRIGNAN' AND isbn='9782711771240' AND publication_year=2004)
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2907) AND survivor_book_id=930)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=930)<>2
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=930 AND location_id=1 AND copies=1)
 OR (SELECT count(*) FROM book_record)<>2467
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'Trignan records or totals did not verify'; END IF;
END $$;
SELECT book_id,title,isbn FROM book WHERE book_id=930;
