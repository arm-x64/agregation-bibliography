DO $$
BEGIN
 IF EXISTS (SELECT 1 FROM book_record WHERE book_id IN (2887))
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=912 AND authors='Siegfried SELBERHERR; Hannes STIPPEL; Ernst STRASSER' AND isbn IS NULL AND publication_year=1993)
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2887) AND survivor_book_id=912)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=912)<>2
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=912 AND location_id=1 AND copies=1)
 OR (SELECT count(*) FROM book_record)<>2443
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'Selberherr–Stippel–Strasser records or totals did not verify'; END IF;
END $$;
SELECT book_id,title,isbn FROM book WHERE book_id=912;
