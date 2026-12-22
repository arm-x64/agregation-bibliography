DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2329 OR EXISTS(SELECT FROM book_record WHERE book_id=915)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=915 AND survivor_book_id=1631)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1631 AND publication_year=2013 AND edition_label='4e éd.'
 AND authors='Jean-Pierre SERRE' AND isbn IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1631)
 IS DISTINCT FROM ARRAY['0d54849c-5c5a-45d6-bb77-daa445a6d40d','1c4fef34-963a-4394-8788-2a27de2104bf','2891620a-2c92-4071-a3a3-d440e96659f3','67a3aa3e-0185-423b-8d75-8643e8cb99df','81600dfa-06e1-434b-9f73-0443434c33b4','e389b571-7846-405c-990a-c05c9fe4d5c9','f5feeb11-e54f-4a7e-aaab-2de68e9b6cb3']::uuid[]
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2888 AND publication_year=1995 AND edition_label IS NULL)
 OR (SELECT array_agg(import_row_id) FROM book_source WHERE book_id=2888) IS DISTINCT FROM ARRAY['fb81dff4-e9d6-4530-b876-9e65fa5d041c']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=1631 AND copies=3 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Serre mismatch'; END IF;
END $$;
