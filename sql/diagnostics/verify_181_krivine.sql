DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2339 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2763))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2763) AND survivor_book_id=749)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=749 AND publication_year=1972 AND authors='Jean-Louis KRIVINE' AND publisher='PUF' AND isbn IS NULL AND edition_label='2e édition revue et augmentée')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=749)
 IS DISTINCT FROM ARRAY['2b238cd3-b266-4862-bbcd-b4a80a89ca96','98c0aad1-bd75-442e-93b7-a558aa9de238']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=749 AND copies=2 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Krivine mismatch'; END IF;
END $$;
