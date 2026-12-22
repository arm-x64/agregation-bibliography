DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2341 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2711))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2711) AND survivor_book_id=688)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=688 AND publication_year=1996 AND authors='Gene H. GOLUB; Charles F. VAN LOAN' AND publisher='Wiley' AND isbn IS NULL AND edition_label IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=688)
 IS DISTINCT FROM ARRAY['231b85b1-5e4e-4cd1-a645-7c5682bab840','821a4c88-0f20-4ae4-ae4d-8ed7d2f2932b']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=688 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Golub mismatch'; END IF;
END $$;
