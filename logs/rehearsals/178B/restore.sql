\set ON_ERROR_STOP on
BEGIN;
LOCK TABLE book_record, book_author, book_source, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
\ir diagnostics/verify_178_hardy.sql
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 THEN RAISE EXCEPTION 'Test only'; END IF;
END $$;
INSERT INTO book_record OVERRIDING SYSTEM VALUE SELECT (jsonb_populate_record(NULL::book_record,original_book)).*
FROM editorial_book_merge_archive WHERE retired_book_id=2736;
INSERT INTO book_author SELECT a.* FROM editorial_book_merge_archive e,
LATERAL jsonb_populate_recordset(NULL::book_author,e.author_links) a WHERE retired_book_id=2736;
UPDATE book_source SET book_id=2736 WHERE book_id=714 AND import_row_id='672a04fd-c353-427f-80d3-dcf8ede70cfa';
UPDATE book_record SET publication_year=NULL,edition_label=NULL WHERE book_id=714;
DELETE FROM editorial_book_merge_archive WHERE retired_book_id=2736;
DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (714,2736) AND publication_year IS NULL AND edition_label IS NULL
 AND authors='Godfrey Harold HARDY; Edward Maitland WRIGHT')<>2
 OR NOT EXISTS(SELECT FROM book_source WHERE book_id=2736 AND import_row_id='672a04fd-c353-427f-80d3-dcf8ede70cfa')
 THEN RAISE EXCEPTION 'Restore failed'; END IF;
END $$;
COMMIT;
