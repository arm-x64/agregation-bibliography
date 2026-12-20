DO $$
BEGIN
 IF EXISTS (SELECT 1 FROM book_record WHERE book_id IN (2734))
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=713 AND authors='Pierre HAMMAD; Armand TARANCO' AND isbn IS NULL AND publication_year IS NULL)
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2734) AND survivor_book_id=713)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=713)<>2
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=713 AND location_id=1 AND copies=2)
 OR (SELECT count(*) FROM book_record)<>2453
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'Hammad–Taranco records or totals did not verify'; END IF;
END $$;
SELECT book_id,title,isbn FROM book WHERE book_id=713;
