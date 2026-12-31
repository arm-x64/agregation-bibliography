DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2318 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2496,2875))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2496,2875) AND survivor_book_id=1067)<>2
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1067 AND lower(title)='théorie algébrique des nombres' AND publication_year=1971 AND authors='Pierre SAMUEL' AND publisher='Hermann' AND isbn IS NULL AND edition_label='2e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1067)
 IS DISTINCT FROM ARRAY['249d6917-e91d-4e73-a540-cfe7c3eec986','2d36b179-47d6-4fac-bf8e-e92c8e98ccf8','64c178d2-1c7f-402b-a7f3-81974d8a70ce','7c7d7ea6-e8bc-4bd5-8c16-bd70df57c606','8e5e31b3-f372-4dc6-a83d-82c4be1b3096','c160acea-c6b3-41cd-bd4e-1064c41324f7','d77ffe94-9f91-41bb-8ae3-cd44c89c888b']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=1067 AND copies=3 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Samuel mismatch'; END IF;
END $$;
