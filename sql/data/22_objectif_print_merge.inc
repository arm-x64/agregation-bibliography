LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE objectif_expected_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE objectif_other_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (1000,1445);
CREATE TEMP TABLE objectif_other_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id<>1000;
CREATE TEMP TABLE objectif_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE objectif_dependencies ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE objectif_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM book WHERE book_id=1000 AND isbn='2914010923'
                AND publication_year=2005 AND edition_label='2e édition' AND lower(title)='objectif agrégation'
                AND authors='Vincent BECK; Jérôme MALICK; Gabriel PEYRÉ' AND publisher='Éditions H&K')
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=1445 AND isbn IS NULL
                AND publication_year=2005 AND edition_label='2e édition'
                AND lower(title)='objectif agrégation'
                AND authors='Vincent BECK; Jérôme MALICK; Gabriel PEYRÉ' AND publisher='H&K')
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1000)
    IS DISTINCT FROM (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1445)
 OR (SELECT count(*) FROM book_source WHERE book_id=1000)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=1445)<>6
 OR EXISTS (SELECT 1 FROM book_source a JOIN book_source b USING(import_row_id) WHERE a.book_id=1000 AND b.book_id=1445)
 OR EXISTS (SELECT 1 FROM book_availability WHERE book_id=1000)
 OR (SELECT count(*) FROM book_availability WHERE book_id=1445)<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=1445 AND location_id=1 AND copies=4)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (1000,1445) OR prerequisite_id IN (1000,1445))
 THEN RAISE EXCEPTION 'Unexpected Objectif agrégation edition, sources, holdings, or dependency state'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT 1000,1445,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=1000),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=1000),
        'H&K, Objectif agrégation, second edition, 2005. Publisher confirms ISBN 2914010923; the other record had no ISBN.'
 FROM book_record r WHERE book_id=1000;
 UPDATE objectif_expected_sources SET book_id=1445 WHERE book_id=1000;
 UPDATE book_source SET book_id=1445 WHERE book_id=1000;
 DELETE FROM book_record WHERE book_id=1000;
 UPDATE book_record SET isbn='2914010923',
   notes=concat_ws(E'\n',notes,'Duplicate 1000 merged: H&K confirms ISBN 2-914010-92-3 for the second edition (2005).') WHERE book_id=1445;

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE objectif_expected_sources)
            UNION ALL (TABLE objectif_expected_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE objectif_holdings)
            UNION ALL (TABLE objectif_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE objectif_dependencies)
            UNION ALL (TABLE objectif_dependencies EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE objectif_imports)
            UNION ALL (TABLE objectif_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE objectif_other_authors)
            UNION ALL (TABLE objectif_other_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>1445 EXCEPT ALL TABLE objectif_other_books)
            UNION ALL (TABLE objectif_other_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>1445))
 THEN RAISE EXCEPTION 'Merge changed protected records or lost a citation'; END IF;
END $$;

