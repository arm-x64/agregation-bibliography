DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2320 OR EXISTS(SELECT FROM book_record WHERE book_id IN (1108))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (1108) AND survivor_book_id=1049)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1049 AND lower(title)='modern computer algebra' AND publication_year=2003 AND authors='Joachim VON ZUR GATHEN; Jürgen GERHARD' AND publisher='Cambridge University Press' AND isbn IS NULL AND edition_label='2nd edition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1049)
 IS DISTINCT FROM ARRAY['00fe46d9-0763-495e-b9a2-661d8df02433','665a226a-3d7a-49c0-8f1b-819a37130ba0','9d85c2fa-4508-44a7-bc65-ab2d1d9e1758','fb95a59d-be8d-4d78-9692-7a981cb8e045']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=1049 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Gathen et Gerhard mismatch'; END IF;
END $$;
