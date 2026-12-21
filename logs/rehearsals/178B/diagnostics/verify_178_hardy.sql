DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2340 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2736))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2736) AND survivor_book_id=714)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=714 AND publication_year=2008 AND authors='Godfrey Harold HARDY; Edward Maitland WRIGHT' AND publisher='Oxford' AND isbn IS NULL AND edition_label='6e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=714)
 IS DISTINCT FROM ARRAY['672a04fd-c353-427f-80d3-dcf8ede70cfa','7e1459c2-a626-4ea7-99c6-8c89e92a3266']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=714 AND copies=2 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Hardy mismatch'; END IF;
END $$;
