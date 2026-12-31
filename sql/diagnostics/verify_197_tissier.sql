DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2325 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2904))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2904) AND survivor_book_id=926)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=926 AND publication_year=1995 AND authors='Alain TISSIER' AND publisher='Bréal' AND isbn IS NULL AND edition_label='2e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id DESC) FROM book_source WHERE book_id=926)
 IS DISTINCT FROM ARRAY['b47b3979-553f-43f6-9b46-acfa8eb6799a','30bac372-a449-4465-9b28-1d95e08932dc']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=926 AND copies=4 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Tissier mismatch'; END IF;
END $$;
