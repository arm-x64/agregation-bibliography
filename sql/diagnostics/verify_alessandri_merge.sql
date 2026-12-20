DO $$
BEGIN
 IF EXISTS (SELECT 1 FROM book_record WHERE book_id IN (449,2534))
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=1479 AND authors='Michel ALESSANDRI' AND isbn='9782100045563' AND publication_year=1999)
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (449,2534) AND survivor_book_id=1479)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id=1479)<>8
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=1479 AND location_id=1 AND copies=1)
 OR (SELECT count(*) FROM book_record)<>2484
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'Alessandri records or totals did not verify'; END IF;
END $$;
SELECT book_id,title,isbn FROM book WHERE book_id=1479;
