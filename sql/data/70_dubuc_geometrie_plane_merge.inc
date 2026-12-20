LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE dubuc_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE dubuc_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE dubuc_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2665,628);
CREATE TEMP TABLE dubuc_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2665);
CREATE TEMP TABLE dubuc_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE dubuc_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2665,628) AND authors='Serge DUBUC' AND publisher='PUF'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='géométrieplane'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=628 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2665) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (628,2665))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (628,2665) AND author_id=300 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2665,628))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2665,628))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2665,628))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=628 AND location_id=1 AND copies=4)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2665,628) OR prerequisite_id IN (2665,628))
 THEN RAISE EXCEPTION 'Unexpected Dubuc group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,628,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed PUF edition, 1971, according to university library catalogues; confirmed by PUF.'
 FROM book_record r WHERE book_id IN (2665);
 UPDATE dubuc_sources SET book_id=628 WHERE book_id IN (2665);
 UPDATE book_source SET book_id=628 WHERE book_id IN (2665);
 UPDATE book_record SET publication_year=1971,isbn='9782130316688',notes=concat_ws(E'\n',notes,'Duplicate 2665 merged. University library catalogues identify the PUF print edition as 1971. The university catalogue confirms ISBN 9782130316688.') WHERE book_id=628;
 DELETE FROM book_record WHERE book_id IN (2665);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE dubuc_sources) UNION ALL (TABLE dubuc_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE dubuc_holdings) UNION ALL (TABLE dubuc_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE dubuc_deps) UNION ALL (TABLE dubuc_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE dubuc_imports) UNION ALL (TABLE dubuc_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE dubuc_authors) UNION ALL (TABLE dubuc_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>628 EXCEPT ALL TABLE dubuc_books)
     UNION ALL (TABLE dubuc_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>628))
 THEN RAISE EXCEPTION 'Dubuc merge changed protected records'; END IF;
END $$;









