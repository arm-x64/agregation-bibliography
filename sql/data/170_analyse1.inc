LOCK TABLE book_record, book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
\ir ../diagnostics/check_170_analyse1.inc
DO $$
DECLARE other_record jsonb;
BEGIN
 SELECT to_jsonb(b) INTO STRICT other_record FROM book b WHERE book_id=3019;
 UPDATE book_record SET publication_year=2003, edition_label='1re édition'
 WHERE book_id=662 AND publication_year IS NULL AND edition_label IS NULL;
 IF NOT FOUND OR other_record IS DISTINCT FROM (SELECT to_jsonb(b) FROM book b WHERE book_id=3019)
 THEN RAISE EXCEPTION 'Unexpected Analyse 1 state'; END IF;
END $$;
\ir ../diagnostics/verify_170_analyse1.sql
