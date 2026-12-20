LOCK TABLE book_record IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database() <> 'zuily_merge_test' OR current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM book_record) <> 2369
 OR NOT EXISTS (SELECT FROM book WHERE book_id=1129 AND title='Géométrie, tome 2'
    AND authors='Marcel BERGER' AND publisher='Nathan'
    AND publication_year IS NULL AND notes='Merged duplicate book(s): 1155, 1968.')
 THEN RAISE EXCEPTION 'Unexpected Berger baseline'; END IF;
END $$;
CREATE TEMP TABLE prior_berger ON COMMIT DROP AS SELECT * FROM book WHERE book_id=509;
SELECT book_id, publication_year FROM book WHERE book_id IN (509,1129);
UPDATE book_record SET publication_year=1977,
 notes=notes || E'\nAnnée retenue sur décision éditoriale selon Jill-Jênn Vie, dog.pdf p. 25. Conserver séparément le tome 2 de 1990 (509).'
WHERE book_id=1129;
DO $$
BEGIN
 IF EXISTS (TABLE prior_berger EXCEPT SELECT * FROM book WHERE book_id=509)
 THEN RAISE EXCEPTION 'Changed 1990 record'; END IF;
END $$;
\ir ../diagnostics/check_136_berger.inc
