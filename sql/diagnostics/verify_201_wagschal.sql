DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2323 OR EXISTS(SELECT FROM book_record WHERE book_id IN (3063))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (3063) AND survivor_book_id=941)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=941 AND publication_year=2012 AND authors='Claude WAGSCHAL' AND publisher='Hermann' AND isbn IS NULL AND edition_label='Nouvelle édition revue et augmentée')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=941)
 IS DISTINCT FROM ARRAY['18bd70c9-2ad8-48c4-9a5c-d11d94285799','cdb70f7c-7c99-404e-adb5-8003d8e15855']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=941 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Wagschal mismatch'; END IF;
END $$;
