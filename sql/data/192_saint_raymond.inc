LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2330
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (897,3059)
 AND authors='Jean SAINT RAYMOND' AND publisher='Calvage & Mounet' AND title='Topologie, calcul différentiel et variable complexe'
 AND isbn IS NULL AND ((book_id=897 AND edition_label IS NULL) OR (book_id=3059 AND edition_label='Nouvelle édition'))) IS DISTINCT FROM ARRAY[NULL,2008]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (897,3059))
 IS DISTINCT FROM ARRAY['0790c843-93f6-46ca-becf-a761c9179658','05afd14f-237e-4450-8ad6-934f3a5f8520']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (897,3059))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Saint Raymond baseline'; END IF;
 UPDATE book_record SET publication_year=2007, edition_label='1re édition' WHERE book_id=897;
 UPDATE book_record SET title=title || ' — Cours et exercices' WHERE book_id IN (897,3059);
END $$;
\ir ../diagnostics/verify_192_saint_raymond.sql
