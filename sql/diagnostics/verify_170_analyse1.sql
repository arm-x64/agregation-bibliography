\ir check_170_analyse1.inc
DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM book WHERE book_id=662 AND publication_year=2003 AND edition_label='1re édition')
 OR NOT EXISTS(SELECT FROM book WHERE book_id=3019 AND publication_year=2007 AND edition_label='2e édition revue et augmentée')
 THEN RAISE EXCEPTION 'Unexpected Analyse 1 editions'; END IF;
END $$;
