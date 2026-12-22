DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2330 OR EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=3059)
 OR (SELECT count(*) FROM book WHERE authors='Jean SAINT RAYMOND' AND publisher='Calvage & Mounet' AND isbn IS NULL
 AND title='Topologie, calcul différentiel et variable complexe — Cours et exercices' AND ((book_id=897 AND publication_year=2007 AND edition_label='1re édition')
 OR (book_id=3059 AND publication_year=2008 AND edition_label='Nouvelle édition')))<>2
 OR (SELECT array_agg(book_id ORDER BY import_row_id) FROM book_source WHERE book_id IN (897,3059)) IS DISTINCT FROM ARRAY[3059,897]::bigint[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=897 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Saint Raymond mismatch'; END IF;
END $$;
