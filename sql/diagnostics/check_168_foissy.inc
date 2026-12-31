DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2348 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 OR (SELECT count(*) FROM book WHERE book_id IN (656,982) AND title='Algèbre et calcul formel' AND publisher='Ellipses')<>2
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1006 AND authors='Loïc FOISSY; Odile FLEURY; Alain NINET' AND publication_year=2023)
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (656,982))
 IS DISTINCT FROM ARRAY['d9559f8e-d5d0-4adf-9339-a6a63987661f','b4be3fd6-185f-42e5-96da-10484d3b4c95']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id=656)<>1
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (656,982))<>1
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=656 AND copies=2 AND location_id=1)
 THEN RAISE EXCEPTION 'Foissy catalog or sources changed'; END IF;
END $$;
SELECT book_id,authors,publication_year,edition_label FROM book WHERE book_id IN (656,982,1006) ORDER BY book_id;
