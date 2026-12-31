DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2316 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2895))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2895) AND survivor_book_id=1080)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1080 AND replace(lower(title),chr(39),'’')='exercices d’algèbre' AND publication_year=2001 AND authors='Aviva SZPIRGLAS' AND publisher='Cassini' AND isbn IS NULL AND edition_label='1re édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1080)
 IS DISTINCT FROM ARRAY['9d20dcb7-c656-4502-a225-73c4aa2e72de','b00295a9-a7c3-43c6-8db5-37410ee4808e']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id IN (1071,1082) AND import_row_id='9d20dcb7-c656-4502-a225-73c4aa2e72de')<>2
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=1080 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Szpirglas mismatch'; END IF;
END $$;
