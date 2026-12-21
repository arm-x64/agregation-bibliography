DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2338 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2770))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2770) AND survivor_book_id=755)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=755 AND publication_year=1993 AND authors='Serge LANG' AND publisher IN ('Addison Wesley','Addison-Wesley') AND isbn IS NULL AND edition_label='3e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=755)
 IS DISTINCT FROM ARRAY['1b39b9a4-8189-4e25-b39e-1da388861161','5fcec1af-d0e1-43b7-9118-2ec48cf8ef31']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=755 AND copies=5 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Lang mismatch'; END IF;
END $$;
