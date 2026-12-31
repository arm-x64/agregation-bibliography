DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2313 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2922))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2922) AND survivor_book_id=1085)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1085 AND lower(title)='a course of modern analysis' AND publication_year=1996 AND authors='Edmund T. WHITTAKER; George N. WATSON' AND publisher='Cambridge' AND isbn IS NULL AND edition_label='4e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1085)
 IS DISTINCT FROM ARRAY['18f82328-5d90-45f2-a40f-9938f553a02b','92b32f91-0803-4c41-9599-355110a8bd02']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=1085 AND copies=3 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Whittaker et Watson mismatch'; END IF;
END $$;
