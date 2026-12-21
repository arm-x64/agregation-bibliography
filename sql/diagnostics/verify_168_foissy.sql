\ir check_168_foissy.inc
DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM book WHERE book_id=656 AND publication_year=2017 AND edition_label='1re édition' AND authors='Loïc FOISSY; Alain NINET')
 OR NOT EXISTS(SELECT FROM book WHERE book_id=982 AND publication_year=2023 AND edition_label='2e édition' AND authors='Loïc FOISSY; Odile FLEURY; Alain NINET')
 THEN RAISE EXCEPTION 'Unexpected Foissy editions'; END IF;
END $$;
