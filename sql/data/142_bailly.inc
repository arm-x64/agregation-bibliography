LOCK TABLE book_record IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book WHERE book_id IN (486,963)
 AND title='Arithmétique et cryptologie' AND publisher='Ellipses'
 AND authors='Gilles BAILLY-MAÎTRE' AND publication_year IS NULL
 AND notes IS NULL AND ((book_id=486 AND edition_label IS NULL) OR (book_id=963 AND edition_label='2e édition')) AND isbn IS NULL)<>2
 THEN RAISE EXCEPTION 'Unexpected Bailly baseline'; END IF;
END $$;
UPDATE book_record SET publication_year=CASE book_id WHEN 486 THEN 2012 ELSE 2020 END,
 notes=CASE book_id WHEN 486 THEN 'Attribution éditoriale à 2012 pour le papier. Le jury 2026 p. 155 ne date pas son exemplaire.'
 ELSE 'Attribution éditoriale à 2020. Le jury 2026 p. 188 précise la deuxième édition numérique sans millésime.' END
WHERE book_id IN (486,963);
\ir ../diagnostics/check_142_bailly.inc
