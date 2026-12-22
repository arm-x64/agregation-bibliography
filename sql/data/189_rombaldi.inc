LOCK TABLE book_record, book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR EXISTS(SELECT FROM book WHERE isbn='9782759823413')
 THEN RAISE EXCEPTION 'Unexpected database or ISBN conflict'; END IF;
 UPDATE book_record SET isbn='9782759823413' WHERE book_id=1021 AND isbn='2759823415';
 IF NOT FOUND THEN RAISE EXCEPTION 'Unexpected paper ISBN'; END IF;
END $$;
\ir ../diagnostics/verify_189_rombaldi.sql
