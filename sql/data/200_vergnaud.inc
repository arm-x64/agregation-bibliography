LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
DECLARE changed integer;
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2324 THEN RAISE EXCEPTION 'Unexpected database'; END IF;
 UPDATE book_record SET publication_year=2018, edition_label='3e édition'
 WHERE publication_year IS NULL AND ((book_id=938 AND edition_label IS NULL)
 OR (book_id=997 AND edition_label='3e édition'));
 GET DIAGNOSTICS changed = ROW_COUNT;
 IF changed<>2 THEN RAISE EXCEPTION 'Unexpected Vergnaud baseline'; END IF;
END $$;
\ir ../diagnostics/verify_200_vergnaud.sql
