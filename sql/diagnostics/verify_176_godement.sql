DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2342 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2434,2707))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2434,2707) AND survivor_book_id=687)<>2
 OR NOT EXISTS(SELECT FROM book WHERE book_id=687 AND publication_year=1966 AND authors='Roger GODEMENT' AND publisher='Hermann')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=687)
 IS DISTINCT FROM ARRAY['51b6c3aa-6f81-4bfa-9997-8ee2654e0c3c','7c646428-85db-4473-b9a0-8f4ea29f4573','9ad388d8-656b-45e5-8215-d0b56dc6d182']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=687 AND copies=4 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Godement mismatch'; END IF;
END $$;
