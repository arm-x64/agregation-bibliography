\ir check_174_gallouet.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (672,3022) AND publication_year=2013 AND edition_label IS NULL)<>2
 THEN RAISE EXCEPTION 'Unexpected Gallouet editions'; END IF;
END $$;
