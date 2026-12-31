LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2333
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (882,2868)
 AND authors='Jean-Étienne ROMBALDI' AND publisher='EDP Sciences' AND title='Analyse matricielle'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (882,2868))
 IS DISTINCT FROM ARRAY['ff6dde8f-e62c-4252-a4e6-56ba56ad33b8','fce5b463-a440-4288-9b3a-358a9d60a594']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (882,2868))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Rombaldi baseline'; END IF;
 UPDATE book_record SET title='Analyse matricielle — Cours et exercices résolus', publication_year=2019 WHERE book_id=994 AND title='Analyse matricielle' AND publication_year IS NULL AND edition_label='2e édition';
 IF NOT FOUND THEN RAISE EXCEPTION 'Unexpected digital record'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,882,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Rombaldi 1999, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2868);
 UPDATE book_source SET book_id=882 WHERE book_id IN (2868);
 UPDATE book_record SET title='Analyse matricielle — Cours et exercices résolus', publication_year=1999, edition_label='1re édition' WHERE book_id=882;
 DELETE FROM book_record WHERE book_id IN (2868);
END $$;
\ir ../diagnostics/verify_188_rombaldi.sql
