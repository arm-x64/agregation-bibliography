LOCK TABLE book_record IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book WHERE book_id IN (494,2577)
 AND title='Decrypted secrets. Methods and maxims of cryptology' AND publisher='Springer'
 AND authors='Friedrich L. BAUER' AND publication_year IS NULL
 AND notes IS NULL AND edition_label IS NULL AND isbn IS NULL)<>2
 THEN RAISE EXCEPTION 'Unexpected Bauer baseline'; END IF;
END $$;
UPDATE book_record SET publication_year=CASE book_id WHEN 494 THEN 2007 ELSE 2002 END,
 notes=CASE book_id WHEN 494 THEN 'Attribution éditoriale à 2007 (Springer). Le jury 2026 p. 156 ne date pas son exemplaire.'
 ELSE 'Attribution éditoriale à 2002. Rennes 2007, liste A p. 2, ne précise pas le millésime.' END
WHERE book_id IN (494,2577);
\ir ../diagnostics/check_144_bauer.inc
