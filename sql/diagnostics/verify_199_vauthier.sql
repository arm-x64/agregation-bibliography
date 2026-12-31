DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2324 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2913))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2913) AND survivor_book_id=937)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=937 AND publication_year=1994 AND authors='Jacques VAUTHIER; Jean-Jacques PRAT' AND publisher='Masson' AND isbn IS NULL AND edition_label='2e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=937)
 IS DISTINCT FROM ARRAY['850bb09a-98a8-4fe6-af24-523ca0a1ac88','d236bea5-808b-47d3-aff4-99372db87645']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=937 AND copies=3 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Vauthier et Prat mismatch'; END IF;
END $$;
