LOCK TABLE book_record IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR NOT EXISTS(SELECT FROM book WHERE book_id=501 AND publication_year IS NULL AND edition_label IS NULL
 AND notes IS NULL AND publisher='Dunod' AND authors='Sylvie BENZONI-GAVAGE'
 AND title='Calcul différentiel et équations différentielles')
 THEN RAISE EXCEPTION 'Unexpected Benzoni baseline'; END IF;
END $$;
UPDATE book_record SET publication_year=2014, edition_label='2e édition',
 notes='Attribution éditoriale à la deuxième édition papier de 2014 (BnF cb437865655). Le jury 2026 p. 156 ne date pas ses deux exemplaires. Conserver séparément la fiche 965.'
WHERE book_id=501;
\ir ../diagnostics/check_145_benzoni.inc
