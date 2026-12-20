DO $$
BEGIN
 IF EXISTS (SELECT 1 FROM book_record WHERE book_id=998)
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=2995 AND isbn='9782729839031'
                AND publication_year=2008 AND edition_label IS NULL)
 OR NOT EXISTS (SELECT 1 FROM editorial_book_merge_archive WHERE retired_book_id=998 AND survivor_book_id=2995
                AND original_book->>'isbn'='2729839038' AND jsonb_array_length(source_links)=1)
 OR (SELECT count(*) FROM book_source WHERE book_id=2995)<>3
 OR EXISTS (SELECT 1 FROM book_availability WHERE book_id=2995)
 OR (SELECT count(*) FROM book_record)<>2490
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'El Amrani final record or catalogue totals did not verify'; END IF;
END $$;
SELECT b.book_id,b.title,b.isbn,
 (SELECT count(*) FROM book_source s WHERE s.book_id=b.book_id) AS source_links,
 (SELECT sum(copies) FROM book_availability a WHERE a.book_id=b.book_id) AS copies
FROM book b WHERE b.book_id=2995;
