LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2323
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1030,2587)
 AND authors='Peter J. BICKEL; Kjell A. DOKSUM' AND publisher='Prentice Hall' AND lower(title)='mathematical statistics'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (1030,2587))
 IS DISTINCT FROM ARRAY['bee654f4-842c-4feb-bc7b-b88dda5833f8','a93d288b-b9a1-4d2e-ac20-591d50415045']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (1030,2587))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Bickel et Doksum baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1030,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Bickel et Doksum 1977, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2587);
 UPDATE book_source SET book_id=1030 WHERE book_id IN (2587);
 UPDATE book_record SET title='Mathematical Statistics: Basic Ideas and Selected Topics', publication_year=1977, edition_label='1re édition' WHERE book_id=1030;
 DELETE FROM book_record WHERE book_id IN (2587);
END $$;
\ir ../diagnostics/verify_202_bickel.sql
