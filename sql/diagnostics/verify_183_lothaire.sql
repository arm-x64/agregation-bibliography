DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2337 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2795))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2795) AND survivor_book_id=785)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=785 AND publication_year=2002 AND authors='M. Lothaire' AND publisher='Cambridge' AND isbn IS NULL AND edition_label='Relié')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=785)
 IS DISTINCT FROM ARRAY['1fb69f9e-7754-4139-943d-ef4d07f8fa57','cfff5383-eec8-41c7-b14c-cd0394913787']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=785 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Lothaire mismatch'; END IF;
END $$;
