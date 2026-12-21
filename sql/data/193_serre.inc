LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE expected_stock ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE expected_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE raw_before ON COMMIT DROP AS SELECT to_jsonb(i) AS row_data FROM import_row i;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2330
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (915,1631,2888)
 AND authors='Jean-Pierre SERRE' AND publisher='PUF'
 AND lower(replace(title,'’',''''))='cours d''arithmétique'
 AND isbn IS NULL AND (edition_label IS NULL OR book_id=1631)) IS DISTINCT FROM ARRAY[NULL,2013,NULL]::int[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (915,1631,2888))<>1
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=915 AND location_id=1 AND copies=3)
 OR (SELECT array_agg(import_row_id) FROM book_source WHERE book_id=915)
 IS DISTINCT FROM ARRAY['81600dfa-06e1-434b-9f73-0443434c33b4']::uuid[]
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Serre baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1631,to_jsonb(r),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Décision utilisateur, 2013. Trois exemplaires transférés à 1631.'
 FROM book_record r WHERE r.book_id=915;
 UPDATE expected_stock SET book_id=1631 WHERE book_id=915;
 UPDATE expected_sources SET book_id=1631 WHERE book_id=915;
 UPDATE book_availability SET book_id=1631 WHERE book_id=915;
 UPDATE book_source SET book_id=1631 WHERE book_id=915;
 UPDATE book_record SET publication_year=1995 WHERE book_id=2888 AND edition_label IS NULL;
 DELETE FROM book_record WHERE book_id=915;
 IF EXISTS(TABLE expected_stock EXCEPT ALL TABLE book_availability)
 OR EXISTS(TABLE expected_sources EXCEPT ALL TABLE book_source)
 OR EXISTS(TABLE raw_before EXCEPT ALL SELECT to_jsonb(i) FROM import_row i)
 THEN RAISE EXCEPTION 'Unexpected inventory or citation change'; END IF;
END $$;
\ir ../diagnostics/verify_193_serre.sql
