LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE expected_stock ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE expected_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE raw_before ON COMMIT DROP AS SELECT to_jsonb(i) AS row_data FROM import_row i;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2332
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (885,2490)
 AND authors='Jean-Étienne ROMBALDI' AND publisher='EDP Sciences'
 AND lower(replace(title,'’',''''))='thèmes pour l''agrégation de mathématiques'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,2000]::int[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (885,2490))<>1
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=885 AND location_id=1 AND copies=2)
 OR (SELECT array_agg(import_row_id) FROM book_source WHERE book_id=885)
 IS DISTINCT FROM ARRAY['08742a57-bd7d-4793-80e1-f9a40af24405']::uuid[]
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Themes baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,2490,to_jsonb(r),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Décision utilisateur, première édition 1999. Deux exemplaires transférés à 2490.'
 FROM book_record r WHERE r.book_id=885;
 UPDATE expected_stock SET book_id=2490 WHERE book_id=885;
 UPDATE expected_sources SET book_id=2490 WHERE book_id=885;
 UPDATE book_availability SET book_id=2490 WHERE book_id=885;
 UPDATE book_source SET book_id=2490 WHERE book_id=885;
 UPDATE book_record SET publication_year=1999, edition_label='1re édition',
 notes=replace(replace(notes,'Conservation du millésime cité 2000 sans attribuer un tirage ni ajouter d’ISBN.',
 'Le millésime 2000 reste dans la citation originale de NewMegaMaths.'),
 'La fiche 885 de 2026 et son inventaire restent séparés.',
 'La fiche 885 du jury 2026 est fusionnée ici avec ses deux exemplaires.')
 WHERE book_id=2490;
 DELETE FROM book_record WHERE book_id=885;
 IF EXISTS(TABLE expected_stock EXCEPT ALL TABLE book_availability)
 OR EXISTS(TABLE expected_sources EXCEPT ALL TABLE book_source)
 OR EXISTS(TABLE raw_before EXCEPT ALL SELECT to_jsonb(i) FROM import_row i)
 THEN RAISE EXCEPTION 'Unexpected inventory or citation change'; END IF;
END $$;
\ir ../diagnostics/verify_190_themes.sql
