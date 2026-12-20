DO $$
DECLARE linked bigint[];
BEGIN
 SELECT array_agg(s.book_id ORDER BY s.book_id) INTO linked FROM book_source s
 JOIN import_book_candidate c USING(import_row_id)
 WHERE c.source_filename='agreg-maths.fr__livres.csv' AND c.source_row_number=364;
 IF linked IS DISTINCT FROM ARRAY[1143]::bigint[]
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=1143
    AND authors='Jean-Marie ARNAUDIÈS; Henri FRAYSSE' AND publication_year IS NULL AND edition_label IS NULL AND isbn IS NULL)
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=3037
    AND authors='Jacqueline LELONG-FERRAND; Jean-Marie ARNAUDIÈS' AND publication_year=1993 AND edition_label='4e édition')
 OR NOT EXISTS (SELECT 1 FROM book_source s JOIN import_book_candidate c USING(import_row_id)
    WHERE c.source_filename='agreg-maths.fr__livres.csv' AND c.source_row_number=419 AND s.book_id=3037)
 OR (SELECT count(*) FROM book_source WHERE book_id=3037)<>2
 THEN RAISE EXCEPTION 'The final Arnaudiès–Fraysse provenance links differ'; END IF;
END $$;
