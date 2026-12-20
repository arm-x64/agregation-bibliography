LOCK TABLE book_record IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database() <> 'zuily_merge_test' OR current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM book_record) <> 2369
 OR NOT EXISTS (SELECT FROM book WHERE book_id=607 AND title='Cours d’algèbre : primalité, divisibilité, codes'
    AND authors='Michel DEMAZURE' AND publisher='Cassini'
    AND isbn IS NULL AND publication_year IS NULL AND notes IS NULL AND edition_label IS NULL)
 OR EXISTS (SELECT FROM book_record WHERE isbn='9782842251277')
 THEN RAISE EXCEPTION 'Unexpected Demazure baseline'; END IF;
END $$;
CREATE TEMP TABLE prior_demazure ON COMMIT DROP AS SELECT * FROM book WHERE book_id=1970;
SELECT book_id, publication_year, isbn FROM book WHERE book_id IN (607,1970);
UPDATE book_record SET publication_year=2008, isbn='9782842251277',
 notes='Attribution éditoriale à la parution Cassini de 2008 (ISBN cité par le jury interne 2020 p. 51). Le jury 2026 p. 164 indique cinq exemplaires sans année ni ISBN. Conserver séparément la fiche 1970 de 1997.'
WHERE book_id=607;
DO $$
BEGIN
 IF EXISTS (TABLE prior_demazure EXCEPT SELECT * FROM book WHERE book_id=1970)
 THEN RAISE EXCEPTION 'Changed 1997 record'; END IF;
END $$;
\ir ../diagnostics/check_137_demazure.inc
