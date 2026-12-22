DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2341 OR EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2736)
 OR (SELECT count(*) FROM book WHERE authors='Godfrey Harold HARDY; Edward Maitland WRIGHT' AND publisher='Oxford' AND isbn IS NULL
 AND ((book_id=714 AND publication_year=2008 AND edition_label='6e édition')
 OR (book_id=2736 AND publication_year=1979 AND edition_label='5e édition')))<>2
 OR (SELECT array_agg(book_id ORDER BY import_row_id) FROM book_source WHERE book_id IN (714,2736)) IS DISTINCT FROM ARRAY[2736,714]::bigint[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=714 AND copies=2 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Hardy mismatch'; END IF;
END $$;
