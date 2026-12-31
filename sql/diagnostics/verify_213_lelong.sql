DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2789))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2789) AND survivor_book_id=3037)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=3037 AND lower(title) IN ('cours de mathématiques : tome 2 : analyse','cours de mathématiques, tome 2 : analyse') AND publication_year=1977 AND authors='Jacqueline LELONG-FERRAND; Jean-Marie ARNAUDIÈS' AND publisher='Dunod' AND isbn IS NULL AND edition_label='4e édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=3037)
 IS DISTINCT FROM ARRAY['68e4fe95-4504-4599-ab8b-16bedd99bddd','9ed85292-abda-4b8d-b5fa-6287ae299fa4','c6ee44d8-b5f9-4a1b-8583-8dea78b518cd']::uuid[]
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Lelong-Ferrand et Arnaudiès mismatch'; END IF;
END $$;
