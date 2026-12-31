DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2315 OR EXISTS(SELECT FROM book_record WHERE book_id IN (1531))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (1531) AND survivor_book_id=1082)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1082 AND lower(title)='cours de géométrie' AND publication_year=2000 AND authors='Patrice TAUVEL' AND publisher='Dunod' AND isbn IS NULL AND edition_label IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id DESC) FROM book_source WHERE book_id=1082)
 IS DISTINCT FROM ARRAY['9d20dcb7-c656-4502-a225-73c4aa2e72de','852b05ee-88e1-40e4-adbb-a9338cb9fb03']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id IN (1071,1080) AND import_row_id='9d20dcb7-c656-4502-a225-73c4aa2e72de')<>2
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=1082 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Tauvel mismatch'; END IF;
END $$;
