DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2356 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 OR (SELECT count(*) FROM book WHERE book_id IN (591,2633)
 AND title='Exercices de probabilités' AND authors='Marie COTTRELL; Valentine GENON-CATALOT; Christian DUHAMEL; Thierry MEYRE'
 AND publisher='Cassini'
 AND isbn IS NULL AND edition_label IS NULL)<>2
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (591,2633))
 IS DISTINCT FROM ARRAY['fcb37ccd-836e-4d4b-961d-6aad366b5018','3c613048-359f-4293-b7da-bd10932cc119']::uuid[]
 OR (SELECT array_agg(book_id::int ORDER BY book_id) FROM book_availability WHERE book_id IN (591,2633)) IS DISTINCT FROM ARRAY[591]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=591 AND copies=2 AND location_id=1)
 THEN RAISE EXCEPTION 'Cottrell catalog or sources changed'; END IF;
END $$;
SELECT book_id,publication_year FROM book WHERE book_id IN (591,2633) ORDER BY book_id;
