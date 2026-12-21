LOCK TABLE book_record, book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
\ir ../diagnostics/check_171_analyse2.inc
DO $$
DECLARE other_record jsonb;
BEGIN
 SELECT to_jsonb(b) INTO STRICT other_record FROM book b WHERE book_id=3020;
 UPDATE book_record SET publication_year=2005, edition_label='1re édition'
 WHERE book_id=663 AND publication_year IS NULL AND edition_label IS NULL;
 IF NOT FOUND OR other_record IS DISTINCT FROM (SELECT to_jsonb(b) FROM book b WHERE book_id=3020)
 THEN RAISE EXCEPTION 'Unexpected Analyse 2 state'; END IF;
END $$;
\ir ../diagnostics/verify_171_analyse2.sql
