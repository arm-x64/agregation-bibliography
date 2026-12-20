LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE demazure_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE demazure_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE demazure_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2651,606);
CREATE TEMP TABLE demazure_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2651);
CREATE TEMP TABLE demazure_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE demazure_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2651,606) AND authors='Michel DEMAZURE' AND publisher='Ellipses'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='catastrophesetbifurcations'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=606 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2651) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (606,2651))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (606,2651) AND author_id=273 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2651,606))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2651,606))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2651,606))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=606 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2651,606) OR prerequisite_id IN (2651,606))
 THEN RAISE EXCEPTION 'Unexpected Demazure group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,606,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Ellipses edition, 1989, according to university library catalogues; confirmed by Ellipses.'
 FROM book_record r WHERE book_id IN (2651);
 UPDATE demazure_sources SET book_id=606 WHERE book_id IN (2651);
 UPDATE book_source SET book_id=606 WHERE book_id IN (2651);
 UPDATE book_record SET publication_year=1989,isbn='9782729889463',notes=concat_ws(E'\n',notes,'Duplicate 2651 merged. University library catalogues identify the Ellipses print edition as 1989. The university catalogue confirms ISBN 9782729889463.') WHERE book_id=606;
 DELETE FROM book_record WHERE book_id IN (2651);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE demazure_sources) UNION ALL (TABLE demazure_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE demazure_holdings) UNION ALL (TABLE demazure_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE demazure_deps) UNION ALL (TABLE demazure_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE demazure_imports) UNION ALL (TABLE demazure_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE demazure_authors) UNION ALL (TABLE demazure_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>606 EXCEPT ALL TABLE demazure_books)
     UNION ALL (TABLE demazure_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>606))
 THEN RAISE EXCEPTION 'Demazure merge changed protected records'; END IF;
END $$;









