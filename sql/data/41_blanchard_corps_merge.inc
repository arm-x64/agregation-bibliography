LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE blanchard_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE blanchard_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE blanchard_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2590,521);
CREATE TEMP TABLE blanchard_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2590);
CREATE TEMP TABLE blanchard_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE blanchard_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2590,521) AND authors='André BLANCHARD' AND publisher='PUF'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='lescorpsnoncommutatifs'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=521 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2590) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (521,2590))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (521,2590) AND author_id=111 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2590,521))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2590,521))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2590,521))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=521 AND location_id=1 AND copies=5)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2590,521) OR prerequisite_id IN (2590,521))
 THEN RAISE EXCEPTION 'Unexpected Blanchard group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,521,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed PUF edition, 1972, according to university library catalogues; confirmed by the CIRM institutional catalogue.'
 FROM book_record r WHERE book_id IN (2590);
 UPDATE blanchard_sources SET book_id=521 WHERE book_id IN (2590);
 UPDATE book_source SET book_id=521 WHERE book_id IN (2590);
 UPDATE book_record SET publication_year=1972,notes=concat_ws(E'\n',notes,'Duplicate 2590 merged. University library catalogues identify the PUF print edition as 1972. No ISBN assigned.') WHERE book_id=521;
 DELETE FROM book_record WHERE book_id IN (2590);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE blanchard_sources) UNION ALL (TABLE blanchard_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE blanchard_holdings) UNION ALL (TABLE blanchard_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE blanchard_deps) UNION ALL (TABLE blanchard_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE blanchard_imports) UNION ALL (TABLE blanchard_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE blanchard_authors) UNION ALL (TABLE blanchard_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>521 EXCEPT ALL TABLE blanchard_books)
     UNION ALL (TABLE blanchard_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>521))
 THEN RAISE EXCEPTION 'Blanchard merge changed protected records'; END IF;
END $$;





