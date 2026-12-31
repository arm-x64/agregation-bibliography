\ir check_167_filbet.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (651,981) AND publication_year=2013 AND edition_label='2e édition')<>2
 THEN RAISE EXCEPTION 'Unexpected Filbet editions'; END IF;
END $$;
