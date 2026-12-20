DO $$
BEGIN
 IF EXISTS (SELECT 1 FROM book_record WHERE book_id IN (2865))
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=877 AND authors='Claudine ROBERT' AND isbn='9782711753208' AND publication_year=2003)
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2865) AND survivor_book_id=877)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=877)<>2
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=877 AND location_id=1 AND copies=1)
 OR (SELECT count(*) FROM book_record)<>2461
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'Robert records or totals did not verify'; END IF;
END $$;
SELECT book_id,title,isbn FROM book WHERE book_id=877;
