LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2335
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (828,2836)
 AND authors='Jacques NEVEU' AND publisher='Masson' AND title='Base mathématique du calcul des probabilités'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (828,2836))
 IS DISTINCT FROM ARRAY['cff23dee-0879-4e60-beaf-0020b182e020','66559256-8ffc-4873-a375-35fa9a86b2e9']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (828,2836))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Neveu baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,828,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Neveu 1970, décision utilisateur, option B.'
 FROM book_record r WHERE r.book_id IN (2836);
 UPDATE book_source SET book_id=828 WHERE book_id IN (2836);
 UPDATE book_record SET title='Bases mathématiques du calcul des probabilités', publication_year=1970, edition_label='2e édition revue et corrigée' WHERE book_id=828;
 DELETE FROM book_record WHERE book_id IN (2836);
END $$;
\ir ../diagnostics/verify_186_neveu.sql
