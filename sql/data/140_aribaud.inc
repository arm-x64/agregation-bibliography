LOCK TABLE book_record IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book WHERE book_id IN (464,2548)
 AND title='Mathématiques. Première année de DEUG' AND publisher='ESKA'
 AND authors='François ARIBAUD; Jacques VAUTHIER' AND publication_year IS NULL
 AND notes IS NULL AND edition_label IS NULL AND isbn IS NULL)<>2
 THEN RAISE EXCEPTION 'Unexpected Aribaud baseline'; END IF;
END $$;
UPDATE book_record SET publication_year=CASE book_id WHEN 464 THEN 1995 ELSE 1989 END,
 notes=CASE book_id WHEN 464 THEN 'Attribution éditoriale à 1995 (BnF cb35737373m). Le jury 2026 p. 154 ne date pas son exemplaire.'
 ELSE 'Attribution éditoriale à 1989 (BnF cb35287898h). Rennes 2007, liste A p. 1, ne précise pas le millésime.' END
WHERE book_id IN (464,2548);
\ir ../diagnostics/check_140_aribaud.inc
