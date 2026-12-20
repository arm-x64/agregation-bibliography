LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE devanz_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE devanz_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE devanz_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2657,613);
CREATE TEMP TABLE devanz_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2657);
CREATE TEMP TABLE devanz_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE devanz_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2657,613) AND authors='Christian DEVANZ; M''Hamed ELHODAÏBI' AND publisher='Ellipses'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='exercicescorrigésdemathématiquesposésàloraldesensitome2'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=613 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2657) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (613,2657))<>4
 OR (SELECT count(*) FROM book_author WHERE book_id IN (613,2657) AND ((author_id=281 AND position=1) OR (author_id=325 AND position=2)))<>4
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2657,613))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2657,613))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2657,613))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=613 AND location_id=1 AND copies=4)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2657,613) OR prerequisite_id IN (2657,613))
 THEN RAISE EXCEPTION 'Unexpected Devanz–Elhodaïbi group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,613,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Ellipses edition, 1988, according to university library catalogues; ISBN 9782729888398 verified in BnF.'
 FROM book_record r WHERE book_id IN (2657);
 UPDATE devanz_sources SET book_id=613 WHERE book_id IN (2657);
 UPDATE book_source SET book_id=613 WHERE book_id IN (2657);
 UPDATE book_record SET publication_year=1988,isbn='9782729888398',notes=concat_ws(E'\n',notes,'Duplicate 2657 merged. University library catalogues identify the Ellipses print edition as 1988. BnF confirms ISBN 9782729888398.') WHERE book_id=613;
 DELETE FROM book_record WHERE book_id IN (2657);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE devanz_sources) UNION ALL (TABLE devanz_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE devanz_holdings) UNION ALL (TABLE devanz_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE devanz_deps) UNION ALL (TABLE devanz_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE devanz_imports) UNION ALL (TABLE devanz_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE devanz_authors) UNION ALL (TABLE devanz_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>613 EXCEPT ALL TABLE devanz_books)
     UNION ALL (TABLE devanz_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>613))
 THEN RAISE EXCEPTION 'Devanz–Elhodaïbi merge changed protected records'; END IF;
END $$;






