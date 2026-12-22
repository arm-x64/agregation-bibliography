DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2341 OR EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2752)
 OR (SELECT count(*) FROM book WHERE authors='Jean-Pierre KAHANE; Pierre Gilles LEMARIÉ-RIEUSSET' AND publisher='Cassini' AND isbn IS NULL
 AND ((book_id=735 AND publication_year=2016 AND edition_label='2e édition')
 OR (book_id=2752 AND publication_year=1998 AND edition_label='1re édition')))<>2
 OR (SELECT array_agg(book_id ORDER BY import_row_id) FROM book_source WHERE book_id IN (735,2752)) IS DISTINCT FROM ARRAY[2752,735]::bigint[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=735 AND copies=4 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Kahane mismatch'; END IF;
END $$;
