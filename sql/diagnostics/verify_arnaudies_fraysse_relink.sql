DO $$
DECLARE linked bigint[];
BEGIN
 SELECT array_agg(s.book_id ORDER BY s.book_id) INTO linked FROM book_source s
 JOIN import_book_candidate c USING(import_row_id)
 WHERE c.source_filename='agreg-maths.fr__livres.csv' AND c.source_row_number=364;
 IF linked IS DISTINCT FROM ARRAY[1143]::bigint[]
 OR NOT EXISTS (SELECT 1 FROM book_source s JOIN import_book_candidate c USING(import_row_id)
    WHERE c.source_filename='agreg-maths.fr__livres.csv' AND c.source_row_number=419 AND s.book_id=3037)
 OR (SELECT count(*) FROM book_source WHERE book_id=3037)<>2
 OR (SELECT count(*) FROM book_record)<>2497
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3210
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'Reassigned source or reviewed catalog counts differ'; END IF;
END $$;
SELECT b.book_id,b.title,b.authors,b.publication_year,b.edition_label,b.isbn
FROM book b WHERE b.book_id IN (1143,3037) ORDER BY b.book_id;
