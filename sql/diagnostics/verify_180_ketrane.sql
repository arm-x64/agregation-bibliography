DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2340 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2388))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2388) AND survivor_book_id=737)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=737 AND publication_year=2016 AND authors='Hassina KETRANE; Laëtitia ELINEAU' AND publisher='Dunod' AND isbn IS NULL AND edition_label IS NULL AND notes LIKE '%2449%')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=737)
 IS DISTINCT FROM ARRAY['0fe8e78f-ced7-49cd-9bed-e442133ece76','3a855945-1b79-4202-b090-2704a46a8d7f','f08b52d3-5855-4709-8a84-1eb798f2d810']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=737 AND copies=2 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Ketrane mismatch'; END IF;
END $$;
