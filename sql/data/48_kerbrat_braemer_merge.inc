LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE kerbrat_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE kerbrat_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE kerbrat_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2754,736);
CREATE TEMP TABLE kerbrat_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2754);
CREATE TEMP TABLE kerbrat_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE kerbrat_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2754,736) AND authors='Yvan KERBRAT; Jean-Marc BRAEMER' AND publisher='Hermann'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='géométriedescourbesetdessurfaces'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=736 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2754) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (736,2754))<>4
 OR (SELECT count(*) FROM book_author WHERE book_id IN (736,2754) AND ((author_id=504 AND position=1) OR (author_id=139 AND position=2)))<>4
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2754,736))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2754,736))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2754,736))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=736 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2754,736) OR prerequisite_id IN (2754,736))
 THEN RAISE EXCEPTION 'Unexpected Kerbrat–Braemer group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,736,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Hermann edition, 1976, according to university library catalogues; confirmed by the ISAE-ENSMA university catalogue.'
 FROM book_record r WHERE book_id IN (2754);
 UPDATE kerbrat_sources SET book_id=736 WHERE book_id IN (2754);
 UPDATE book_source SET book_id=736 WHERE book_id IN (2754);
 UPDATE book_record SET publication_year=1976,isbn='9782705658410',notes=concat_ws(E'\n',notes,'Duplicate 2754 merged. University library catalogues identify the Hermann print edition as 1976. The ISAE-ENSMA library confirms ISBN 9782705658410.') WHERE book_id=736;
 DELETE FROM book_record WHERE book_id IN (2754);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE kerbrat_sources) UNION ALL (TABLE kerbrat_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE kerbrat_holdings) UNION ALL (TABLE kerbrat_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE kerbrat_deps) UNION ALL (TABLE kerbrat_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE kerbrat_imports) UNION ALL (TABLE kerbrat_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE kerbrat_authors) UNION ALL (TABLE kerbrat_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>736 EXCEPT ALL TABLE kerbrat_books)
     UNION ALL (TABLE kerbrat_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>736))
 THEN RAISE EXCEPTION 'Kerbrat–Braemer merge changed protected records'; END IF;
END $$;







