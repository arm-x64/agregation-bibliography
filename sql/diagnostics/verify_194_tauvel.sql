DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2328 OR EXISTS(SELECT FROM book_record WHERE book_id=917)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=917 AND survivor_book_id=1320)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1320 AND publication_year=2007 AND edition_label='2'
 AND authors='Patrice TAUVEL' AND isbn IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1320)
 IS DISTINCT FROM ARRAY['1ffe48bd-dce3-4a67-aa36-da227c95e281','69815cf2-cf23-4215-8379-a7c7d4a3ffba','7f8941a1-3de2-4e76-8c5f-8ddd8ff662e1']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=1320 AND copies=2 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Tauvel mismatch'; END IF;
END $$;
