DO $$
BEGIN
 IF EXISTS (SELECT 1 FROM book_record WHERE book_id IN (2822))
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=815 AND authors='Jacques MOISAN; André VERNOTTE; Nicolas TOSEL' AND isbn='9782729892937' AND publication_year=1992)
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2822) AND survivor_book_id=815)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=815)<>2
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=815 AND location_id=1 AND copies=2)
 OR (SELECT count(*) FROM book_record)<>2470
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'Moisan–Vernotte–Tosel records or totals did not verify'; END IF;
END $$;
SELECT book_id,title,isbn FROM book WHERE book_id=815;
