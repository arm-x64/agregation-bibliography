LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE expected_stock ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE expected_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE raw_before ON COMMIT DROP AS SELECT to_jsonb(i) AS row_data FROM import_row i;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2329
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (917,1320)
 AND authors='Patrice TAUVEL' AND publisher='Masson'
 AND lower(replace(title,'’',''''))='mathématiques générales pour l''agrégation'
 AND isbn IS NULL AND (edition_label IS NULL OR book_id=1320)) IS DISTINCT FROM ARRAY[NULL,2007]::int[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (917,1320))<>1
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=917 AND location_id=1 AND copies=2)
 OR (SELECT array_agg(import_row_id) FROM book_source WHERE book_id=917)
 IS DISTINCT FROM ARRAY['7f8941a1-3de2-4e76-8c5f-8ddd8ff662e1']::uuid[]
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Tauvel baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1320,to_jsonb(r),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Décision utilisateur, 2007. Deux exemplaires transférés à 1320.'
 FROM book_record r WHERE r.book_id=917;
 UPDATE expected_stock SET book_id=1320 WHERE book_id=917;
 UPDATE expected_sources SET book_id=1320 WHERE book_id=917;
 UPDATE book_availability SET book_id=1320 WHERE book_id=917;
 UPDATE book_source SET book_id=1320 WHERE book_id=917;
 DELETE FROM book_record WHERE book_id=917;
 IF EXISTS(TABLE expected_stock EXCEPT ALL TABLE book_availability)
 OR EXISTS(TABLE expected_sources EXCEPT ALL TABLE book_source)
 OR EXISTS(TABLE raw_before EXCEPT ALL SELECT to_jsonb(i) FROM import_row i)
 THEN RAISE EXCEPTION 'Unexpected inventory or citation change'; END IF;
END $$;
\ir ../diagnostics/verify_194_tauvel.sql
