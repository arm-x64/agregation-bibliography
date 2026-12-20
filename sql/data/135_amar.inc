LOCK TABLE book_record IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database() <> 'zuily_merge_test' OR current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM book_record) <> 2369
 OR NOT EXISTS (SELECT FROM book WHERE book_id=453 AND title='Analyse complexe'
    AND authors='Éric AMAR; Étienne MATHERON' AND publisher='Cassini'
    AND isbn IS NULL AND publication_year IS NULL AND notes IS NULL AND edition_label IS NULL)
 OR EXISTS (SELECT FROM book_record WHERE isbn='9782842252670')
 THEN RAISE EXCEPTION 'Unexpected Amar baseline'; END IF;
END $$;
CREATE TEMP TABLE prior_amar ON COMMIT DROP AS SELECT * FROM book WHERE book_id=2994;
SELECT book_id, publication_year, isbn FROM book WHERE book_id IN (453,2994);
UPDATE book_record SET publication_year=2020, isbn='9782842252670',
 notes='Attribution éditoriale à la parution Cassini de 2020 (BnF cb45790038x). Le jury 2026 p. 153 indique deux exemplaires sans année ni ISBN. Conserver séparément la fiche 2994 de 2004.'
WHERE book_id=453;
DO $$
BEGIN
 IF EXISTS (TABLE prior_amar EXCEPT SELECT * FROM book WHERE book_id=2994)
 THEN RAISE EXCEPTION 'Changed 2004 record'; END IF;
END $$;
\ir ../diagnostics/check_135_amar.inc
