DO $$
BEGIN
 IF EXISTS (SELECT 1 FROM book_record WHERE book_id=1027 OR isbn='2100811800')
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=1089 AND isbn='9782100811809' AND publication_year=2020 AND edition_label='5e édition')
 OR NOT EXISTS (SELECT 1 FROM editorial_book_merge_archive WHERE retired_book_id=1027 AND survivor_book_id=1089
      AND original_book->>'isbn'='2100811800' AND jsonb_array_length(source_links)=1)
 OR (SELECT count(*) FROM book_source WHERE book_id=1089)<>11
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=1089 AND location_id=1 AND copies=5)
 OR (SELECT count(*) FROM book_record)<>2495
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'Final print record, archive, sources, or counts did not verify'; END IF;
END $$;
SELECT b.book_id,b.title,b.isbn,
 (SELECT count(*) FROM book_source s WHERE s.book_id=b.book_id) AS source_links,
 (SELECT sum(copies) FROM book_availability a WHERE a.book_id=b.book_id) AS copies
FROM book b WHERE b.book_id=1089;
