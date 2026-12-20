LOCK TABLE book_record, book_source, book_availability, import_row, dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE fraysse_holdings_before ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE fraysse_dependencies_before ON COMMIT DROP AS TABLE dependency;
DO $$
DECLARE src uuid; link_count bigint; original jsonb; msg text;
BEGIN
 SELECT c.import_row_id,r.raw_data INTO STRICT src,original FROM import_book_candidate c
 JOIN import_row r USING(import_row_id)
 WHERE c.source_filename='agreg-maths.fr__livres.csv' AND c.source_row_number=364;
 IF original::text NOT ILIKE '%Arnaudiès, Fraysse%' OR original::text NOT ILIKE '%Tome 2 : Analyse%'
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=3037
    AND title='Cours de mathématiques, tome 2 : Analyse'
    AND authors='Jacqueline LELONG-FERRAND; Jean-Marie ARNAUDIÈS' AND publication_year=1993 AND edition_label='4e édition')
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=1143
    AND title='Cours de mathématiques. Tome 2 : Analyse'
    AND authors='Jean-Marie ARNAUDIÈS; Henri FRAYSSE'
    AND publication_year IS NULL AND edition_label IS NULL AND isbn IS NULL)
 OR (SELECT array_agg(book_id ORDER BY book_id) FROM book_source WHERE import_row_id=src)
    IS DISTINCT FROM ARRAY[3037]::bigint[]
 THEN RAISE EXCEPTION 'Source, editions, or link differ from the reviewed snapshot'; END IF;
 SELECT count(*) INTO link_count FROM book_source;
 UPDATE book_source SET book_id=1143 WHERE book_id=3037 AND import_row_id=src;
 IF NOT FOUND THEN RAISE EXCEPTION 'Reviewed source link was not moved'; END IF;
 msg := 'Crédit de la citation : Jean-Marie Arnaudiès et Henri Fraysse. Rattachée au tome 2 Analyse non daté (1143), distinct du tome Lelong-Ferrand–Arnaudiès (3037). La citation ne justifie ni année ni ISBN.';
 UPDATE import_row SET processing_notes=concat_ws(E'\n',nullif(processing_notes,''),msg)
 WHERE import_row_id=src AND strpos(coalesce(processing_notes,''),msg)=0;
 IF (SELECT count(*) FROM book_source)<>link_count
 OR (SELECT array_agg(book_id ORDER BY book_id) FROM book_source WHERE import_row_id=src)
    IS DISTINCT FROM ARRAY[1143]::bigint[]
 OR (SELECT raw_data FROM import_row WHERE import_row_id=src) IS DISTINCT FROM original
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE fraysse_holdings_before)
            UNION ALL (TABLE fraysse_holdings_before EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE fraysse_dependencies_before)
            UNION ALL (TABLE fraysse_dependencies_before EXCEPT ALL TABLE dependency))
 THEN RAISE EXCEPTION 'Unexpected change to provenance, holdings or dependencies'; END IF;
END $$;
