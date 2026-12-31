\ir check_171_analyse2.inc
DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM book WHERE book_id=663 AND publication_year=2005 AND edition_label='1re édition')
 OR NOT EXISTS(SELECT FROM book WHERE book_id=3020 AND publication_year=2009 AND edition_label IS NULL)
 THEN RAISE EXCEPTION 'Unexpected Analyse 2 editions'; END IF;
END $$;
