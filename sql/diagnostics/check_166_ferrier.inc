DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2683)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2683 AND survivor_book_id=650)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=650 AND publication_year=1994 AND authors='Jean-Pierre FERRIER' AND isbn IS NULL AND edition_label='2e édition revue et augmentée')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=650)
 IS DISTINCT FROM ARRAY['81617944-2f24-4498-bcbe-7b9b9393c22b','a25174b6-1db0-43bd-b685-331de8366673']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=650) IS DISTINCT FROM ARRAY[2]
 OR (SELECT count(*) FROM book_record)<>2348 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Ferrier verification failed'; END IF;
END $$;
