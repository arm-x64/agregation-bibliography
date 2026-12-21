LOCK TABLE book_record, book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
\ir ../diagnostics/check_174_gallouet.inc
DO $$
DECLARE other_book jsonb;
BEGIN
 SELECT to_jsonb(b) INTO STRICT other_book FROM book b WHERE book_id=3022;
 UPDATE book_record SET publication_year=2013
 WHERE book_id=672 AND publication_year IS NULL AND edition_label IS NULL;
 IF NOT FOUND OR other_book IS DISTINCT FROM (SELECT to_jsonb(b) FROM book b WHERE book_id=3022)
 THEN RAISE EXCEPTION 'Unexpected Gallouet state'; END IF;
END $$;
\ir ../diagnostics/verify_174_gallouet.sql
