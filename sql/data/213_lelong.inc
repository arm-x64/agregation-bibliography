LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2311
 OR (SELECT array_agg(publication_year ORDER BY book_id DESC) FROM book WHERE book_id IN (3037,2789)
 AND authors='Jacqueline LELONG-FERRAND; Jean-Marie ARNAUDIÈS' AND publisher='Dunod' AND lower(title) IN ('cours de mathématiques : tome 2 : analyse','cours de mathématiques, tome 2 : analyse')
 AND isbn IS NULL AND edition_label IS NOT DISTINCT FROM CASE WHEN book_id=3037 THEN '4e édition' END) IS DISTINCT FROM ARRAY[1993,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id DESC, import_row_id) FROM book_source WHERE book_id IN (3037,2789))
 IS DISTINCT FROM ARRAY['68e4fe95-4504-4599-ab8b-16bedd99bddd','c6ee44d8-b5f9-4a1b-8583-8dea78b518cd','9ed85292-abda-4b8d-b5fa-6287ae299fa4']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (3037,2789))<>0
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Lelong-Ferrand et Arnaudiès baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,3037,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Lelong-Ferrand et Arnaudiès 1977, décision utilisateur, option B.'
 FROM book_record r WHERE r.book_id IN (2789);
 UPDATE book_source SET book_id=3037 WHERE book_id IN (2789);
 UPDATE book_record SET publication_year=1977 WHERE book_id=3037;
 DELETE FROM book_record WHERE book_id IN (2789);
END $$;
\ir ../diagnostics/verify_213_lelong.sql
