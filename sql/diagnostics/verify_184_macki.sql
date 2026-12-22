DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2336 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2798))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2798) AND survivor_book_id=788)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=788 AND publication_year=1982 AND authors='Jack MACKI; Aaron STRAUSS' AND publisher='Springer' AND isbn IS NULL AND edition_label='Relié')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id DESC) FROM book_source WHERE book_id=788)
 IS DISTINCT FROM ARRAY['fd5324d1-14d7-4bd7-9fcf-da45db6fcb9d','e58a3d7c-eda8-4799-aa47-442acba8620c']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=788 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Macki et Strauss mismatch'; END IF;
END $$;
