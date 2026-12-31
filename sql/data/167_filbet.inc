LOCK TABLE book_record, book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
\ir ../diagnostics/check_167_filbet.inc
DO $$
DECLARE digital jsonb;
BEGIN
 SELECT to_jsonb(b) INTO STRICT digital FROM book b WHERE book_id=981;
 UPDATE book_record SET publication_year=2013, edition_label='2e édition'
 WHERE book_id=651 AND publication_year IS NULL AND edition_label IS NULL;
 IF NOT FOUND OR digital IS DISTINCT FROM (SELECT to_jsonb(b) FROM book b WHERE book_id=981)
 THEN RAISE EXCEPTION 'Unexpected Filbet state'; END IF;
END $$;
\ir ../diagnostics/verify_167_filbet.sql
