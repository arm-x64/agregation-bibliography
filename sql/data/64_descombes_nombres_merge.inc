LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE descombes_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE descombes_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE descombes_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2654,611);
CREATE TEMP TABLE descombes_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2654);
CREATE TEMP TABLE descombes_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE descombes_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2654,611) AND authors='Roger DESCOMBES' AND publisher='PUF'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='élémentsdethéoriedesnombres'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=611 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2654) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (611,2654))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (611,2654) AND author_id=278 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2654,611))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2654,611))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2654,611))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=611 AND location_id=1 AND copies=2)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2654,611) OR prerequisite_id IN (2654,611))
 THEN RAISE EXCEPTION 'Unexpected Descombes group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,611,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed PUF edition, 1986, according to university library catalogues; confirmed by PUF.'
 FROM book_record r WHERE book_id IN (2654);
 UPDATE descombes_sources SET book_id=611 WHERE book_id IN (2654);
 UPDATE book_source SET book_id=611 WHERE book_id IN (2654);
 UPDATE book_record SET publication_year=1986,isbn='9782130392149',notes=concat_ws(E'\n',notes,'Duplicate 2654 merged. University library catalogues identify the PUF print edition as 1986. The university catalogue confirms ISBN 9782130392149.') WHERE book_id=611;
 DELETE FROM book_record WHERE book_id IN (2654);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE descombes_sources) UNION ALL (TABLE descombes_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE descombes_holdings) UNION ALL (TABLE descombes_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE descombes_deps) UNION ALL (TABLE descombes_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE descombes_imports) UNION ALL (TABLE descombes_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE descombes_authors) UNION ALL (TABLE descombes_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>611 EXCEPT ALL TABLE descombes_books)
     UNION ALL (TABLE descombes_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>611))
 THEN RAISE EXCEPTION 'Descombes merge changed protected records'; END IF;
END $$;









