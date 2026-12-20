DO $$
BEGIN
 IF EXISTS (SELECT 1 FROM book_record WHERE book_id IN (2774))
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=764 AND authors='Daniel LEBORGNE' AND isbn='9782130374954' AND publication_year=1982)
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2774) AND survivor_book_id=764)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=764)<>2
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=764 AND location_id=1 AND copies=3)
 OR (SELECT count(*) FROM book_record)<>2466
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'Leborgne records or totals did not verify'; END IF;
END $$;
SELECT book_id,title,isbn FROM book WHERE book_id=764;
