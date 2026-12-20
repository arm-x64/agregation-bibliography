DO $$
DECLARE src uuid; links bigint[];
BEGIN
 SELECT import_row_id INTO STRICT src FROM import_book_candidate
 WHERE source_filename='agreg-maths.fr__livres.csv' AND source_row_number=138;
 SELECT array_agg(book_id ORDER BY book_id) INTO links FROM book_source WHERE import_row_id=src;
 IF links IS DISTINCT FROM ARRAY[2389,2396]::bigint[]
 OR EXISTS (SELECT 1 FROM book_record WHERE book_id=138)
 OR NOT EXISTS (SELECT 1 FROM editorial_reference_archive a JOIN import_row r ON r.import_row_id=a.source_id
   WHERE a.retired_book_id=138 AND a.source_id=src
     AND a.original_book->>'title'='Algèbre' AND r.raw_data->>'title'='Algèbre' AND r.raw_data->>'author'='Ramis')
 OR (SELECT count(*) FROM book_record)<>2496
 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564
 THEN RAISE EXCEPTION 'The two editorial links, archive, or preserved counts did not verify'; END IF;
END $$;
SELECT s.book_id,b.title FROM editorial_reference_archive a
JOIN book_source s ON s.import_row_id=a.source_id JOIN book b USING(book_id)
WHERE a.retired_book_id=138 ORDER BY s.book_id;
