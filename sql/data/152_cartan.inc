LOCK TABLE book_record IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book WHERE book_id IN (557,2610)
 AND title='Formes différentielles' AND publisher='Hermann'
 AND authors='Henri CARTAN' AND publication_year IS NULL
 AND notes IS NULL AND edition_label IS NULL AND isbn IS NULL)<>2
 THEN RAISE EXCEPTION 'Unexpected Cartan baseline'; END IF;
END $$;
UPDATE book_record SET publication_year=CASE book_id WHEN 557 THEN 2007 ELSE 1967 END,
 notes=CASE book_id WHEN 557 THEN 'Attribution éditoriale à 2007 (Hermann). Le jury 2026 p. 160 ne date pas ses quatre exemplaires.'
 ELSE 'Attribution éditoriale à 1967. Rennes 2007, liste A p. 4, ne précise pas le millésime.' END
WHERE book_id IN (557,2610);
\ir ../diagnostics/check_152_cartan.inc
