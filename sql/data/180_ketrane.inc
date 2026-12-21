LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2341
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (737,2388)
 AND authors='Hassina KETRANE; Laëtitia ELINEAU' AND publisher='Dunod' AND title LIKE 'Épreuve orale d%exemples et d%exercices %CAERPA mathématiques'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,2016]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id,import_row_id) FROM book_source WHERE book_id IN (737,2388))
 IS DISTINCT FROM ARRAY['3a855945-1b79-4202-b090-2704a46a8d7f','0fe8e78f-ced7-49cd-9bed-e442133ece76','f08b52d3-5855-4709-8a84-1eb798f2d810']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (737,2388))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Ketrane et Elineau baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,737,to_jsonb(r),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Ketrane et Elineau 2016, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2388);
 UPDATE book_source SET book_id=737 WHERE book_id IN (2388);
 UPDATE book_record SET publication_year=2016,notes=concat_ws(chr(10),notes,(SELECT notes FROM book_record WHERE book_id=2388)) WHERE book_id=737;
 DELETE FROM book_record WHERE book_id IN (2388);
END $$;
\ir ../diagnostics/verify_180_ketrane.sql
