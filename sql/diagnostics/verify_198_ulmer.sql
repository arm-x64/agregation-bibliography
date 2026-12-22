DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2325
 OR (SELECT count(*) FROM book WHERE authors='Félix ULMER' AND publisher='Ellipses'
 AND lower(title)='théorie des groupes' AND
 ((book_id=933 AND publication_year=2021 AND edition_label='2e édition')
 OR (book_id=1534 AND publication_year=2012)))<>2
 OR (SELECT count(*) FROM book_source WHERE book_id=1534)<>6
 OR (SELECT count(*) FROM book_source WHERE book_id=933)<>1
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=933 AND copies=3 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Ulmer mismatch'; END IF;
END $$;
