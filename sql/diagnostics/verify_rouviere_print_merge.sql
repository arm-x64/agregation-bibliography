DO $$
BEGIN
 IF EXISTS (SELECT 1 FROM book_record WHERE book_id=1023 OR isbn='2842251865')
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=1104 AND isbn='9782842251864'
                AND publication_year=2015 AND edition_label='4e édition revue et corrigée'
                AND notes LIKE '%formerly used 2014%')
 OR NOT EXISTS (SELECT 1 FROM editorial_book_merge_archive WHERE retired_book_id=1023 AND survivor_book_id=1104
                AND original_book->>'isbn'='2842251865' AND jsonb_array_length(source_links)=7)
 OR (SELECT count(*) FROM book_source WHERE book_id=1104)<>8
 OR (SELECT count(*) FROM book_availability WHERE book_id=1104)<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=1104 AND location_id=1 AND copies=4)
 OR (SELECT count(*) FROM book_record)<>2493
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'Rouvière final record or catalogue totals did not verify'; END IF;
END $$;
SELECT b.book_id,b.title,b.isbn,b.publication_year,
 (SELECT count(*) FROM book_source s WHERE s.book_id=b.book_id) AS source_links,
 (SELECT sum(copies) FROM book_availability a WHERE a.book_id=b.book_id) AS copies
FROM book b WHERE b.book_id=1104;
