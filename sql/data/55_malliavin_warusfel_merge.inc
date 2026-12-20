LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE malliavin_warusfel_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE malliavin_warusfel_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE malliavin_warusfel_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2801,791);
CREATE TEMP TABLE malliavin_warusfel_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2801);
CREATE TEMP TABLE malliavin_warusfel_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE malliavin_warusfel_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2801,791) AND authors='Marie-Paule MALLIAVIN; André WARUSFEL' AND publisher='Masson'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='algèbrelinéaireetgéométrieclassiqueexercices'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=791 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2801) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (791,2801))<>4
 OR (SELECT count(*) FROM book_author WHERE book_id IN (791,2801) AND ((author_id=612 AND position=1) OR (author_id=980 AND position=2)))<>4
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2801,791))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2801,791))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2801,791))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=791 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2801,791) OR prerequisite_id IN (2801,791))
 THEN RAISE EXCEPTION 'Unexpected Malliavin–Warusfel group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,791,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Both sources name the Masson exercises volume; a jury report confirms its ISBN 9782225686408. The course volume is separate.'
 FROM book_record r WHERE book_id IN (2801);
 UPDATE malliavin_warusfel_sources SET book_id=791 WHERE book_id IN (2801);
 UPDATE book_source SET book_id=791 WHERE book_id IN (2801);
 UPDATE book_record SET isbn='9782225686408',notes=concat_ws(E'\n',notes,'Duplicate 2801 merged. The jury report identifies the Masson exercises volume, ISBN 9782225686408; the course volume is separate. Publication year remains unspecified.') WHERE book_id=791;
 DELETE FROM book_record WHERE book_id IN (2801);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE malliavin_warusfel_sources) UNION ALL (TABLE malliavin_warusfel_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE malliavin_warusfel_holdings) UNION ALL (TABLE malliavin_warusfel_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE malliavin_warusfel_deps) UNION ALL (TABLE malliavin_warusfel_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE malliavin_warusfel_imports) UNION ALL (TABLE malliavin_warusfel_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE malliavin_warusfel_authors) UNION ALL (TABLE malliavin_warusfel_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>791 EXCEPT ALL TABLE malliavin_warusfel_books)
     UNION ALL (TABLE malliavin_warusfel_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>791))
 THEN RAISE EXCEPTION 'Malliavin–Warusfel merge changed protected records'; END IF;
END $$;








