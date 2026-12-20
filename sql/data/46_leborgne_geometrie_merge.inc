LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE leborgne_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE leborgne_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE leborgne_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2774,764);
CREATE TEMP TABLE leborgne_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2774);
CREATE TEMP TABLE leborgne_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE leborgne_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2774,764) AND authors='Daniel LEBORGNE' AND publisher='PUF'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='calculdifférentieletgéométrie'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=764 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2774) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (764,2774))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (764,2774) AND author_id=563 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2774,764))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2774,764))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2774,764))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=764 AND location_id=1 AND copies=3)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2774,764) OR prerequisite_id IN (2774,764))
 THEN RAISE EXCEPTION 'Unexpected Leborgne group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,764,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed PUF edition, 1982, according to university library catalogues; confirmed by the BnF and the university catalogue.'
 FROM book_record r WHERE book_id IN (2774);
 UPDATE leborgne_sources SET book_id=764 WHERE book_id IN (2774);
 UPDATE book_source SET book_id=764 WHERE book_id IN (2774);
 UPDATE book_record SET publication_year=1982,isbn='9782130374954',notes=concat_ws(E'\n',notes,'Duplicate 2774 merged. University library catalogues identify the PUF print edition as 1982. The BnF and Mostaganem university catalogue confirm ISBN 9782130374954.') WHERE book_id=764;
 DELETE FROM book_record WHERE book_id IN (2774);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE leborgne_sources) UNION ALL (TABLE leborgne_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE leborgne_holdings) UNION ALL (TABLE leborgne_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE leborgne_deps) UNION ALL (TABLE leborgne_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE leborgne_imports) UNION ALL (TABLE leborgne_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE leborgne_authors) UNION ALL (TABLE leborgne_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>764 EXCEPT ALL TABLE leborgne_books)
     UNION ALL (TABLE leborgne_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>764))
 THEN RAISE EXCEPTION 'Leborgne merge changed protected records'; END IF;
END $$;







