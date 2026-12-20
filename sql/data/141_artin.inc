LOCK TABLE book_record IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book WHERE book_id IN (483,2560)
 AND title='Algebra' AND publisher='Prentice Hall'
 AND authors='Michael ARTIN' AND publication_year IS NULL
 AND notes IS NULL AND edition_label IS NULL AND isbn IS NULL)<>2
 THEN RAISE EXCEPTION 'Unexpected Artin baseline'; END IF;
END $$;
UPDATE book_record SET publication_year=CASE book_id WHEN 483 THEN 2011 ELSE 1991 END,
 notes=CASE book_id WHEN 483 THEN 'Attribution éditoriale à 2011 (CiNii BB04089415). Le jury 2026 p. 155 ne date pas ses deux exemplaires.'
 ELSE 'Attribution éditoriale à 1991. Rennes 2007, liste A p. 2, ne précise pas le millésime.' END
WHERE book_id IN (483,2560);
\ir ../diagnostics/check_141_artin.inc
