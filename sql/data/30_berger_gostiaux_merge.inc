LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE berger_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE berger_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE berger_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2586,512);
CREATE TEMP TABLE berger_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2586);
CREATE TEMP TABLE berger_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE berger_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2586,512) AND authors='Marcel BERGER; Bernard GOSTIAUX' AND publisher='Armand Colin'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='géométriedifférentielle'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=512 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2586) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (512,2586))<>4
 OR (SELECT count(*) FROM book_author WHERE book_id IN (512,2586) AND ((author_id=93 AND position=1) OR (author_id=408 AND position=2)))<>4
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2586,512))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2586,512))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2586,512))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=512 AND location_id=1 AND copies=2)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2586,512) OR prerequisite_id IN (2586,512))
 THEN RAISE EXCEPTION 'Unexpected Berger–Gostiaux group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,512,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Armand Colin edition, 1972, according to university library catalogues; distinct from later Springer publications.'
 FROM book_record r WHERE book_id IN (2586);
 UPDATE berger_sources SET book_id=512 WHERE book_id IN (2586);
 UPDATE book_source SET book_id=512 WHERE book_id IN (2586);
 UPDATE book_record SET publication_year=1972,notes=concat_ws(E'\n',notes,'Duplicate 2586 merged. University library catalogues identify the Armand Colin print edition as 1972. No ISBN assigned.') WHERE book_id=512;
 DELETE FROM book_record WHERE book_id IN (2586);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE berger_sources) UNION ALL (TABLE berger_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE berger_holdings) UNION ALL (TABLE berger_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE berger_deps) UNION ALL (TABLE berger_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE berger_imports) UNION ALL (TABLE berger_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE berger_authors) UNION ALL (TABLE berger_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>512 EXCEPT ALL TABLE berger_books)
     UNION ALL (TABLE berger_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>512))
 THEN RAISE EXCEPTION 'Berger–Gostiaux merge changed protected records'; END IF;
END $$;



