LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE old1534 ON COMMIT DROP AS SELECT * FROM book WHERE book_id=1534;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2325 THEN RAISE EXCEPTION 'Unexpected database'; END IF;
 UPDATE book_record SET publication_year=2021, edition_label='2e édition'
 WHERE book_id=933 AND publication_year IS NULL AND edition_label IS NULL AND isbn IS NULL
 AND EXISTS(SELECT FROM book_source WHERE book_id=933 AND import_row_id='219bf1d5-b008-4038-a44f-51043270c20b');
 IF NOT FOUND OR EXISTS(TABLE old1534 EXCEPT SELECT * FROM book WHERE book_id=1534)
 THEN RAISE EXCEPTION 'Unexpected Ulmer records'; END IF;
END $$;
\ir ../diagnostics/verify_198_ulmer.sql
