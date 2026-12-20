DO $$
BEGIN
 IF EXISTS (SELECT 1 FROM book_record WHERE book_id IN (905))
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=3057 AND authors='Michelle SCHATZMAN' AND isbn='9782100487325' AND publication_year=2004 AND edition_label='2e édition')
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (905) AND survivor_book_id=3057)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=3057)<>3
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=3057 AND location_id=1 AND copies=2)
 OR (SELECT count(*) FROM book_record)<>2459
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'Schatzman records or totals did not verify'; END IF;
END $$;
SELECT book_id,title,isbn FROM book WHERE book_id=3057;
