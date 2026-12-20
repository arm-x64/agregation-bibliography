LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE willem_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE willem_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE willem_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2924,950);
CREATE TEMP TABLE willem_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2924);
CREATE TEMP TABLE willem_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE willem_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2924,950) AND authors='Michel WILLEM' AND publisher='Cassini'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='analysefonctionnelleélémentaire'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=950 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2924) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (950,2924))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (950,2924) AND author_id=991 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2924,950))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2924,950))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2924,950))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=950 AND location_id=1 AND copies=3)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2924,950) OR prerequisite_id IN (2924,950))
 THEN RAISE EXCEPTION 'Unexpected Willem group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,950,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Cassini edition, 2003, according to university library catalogues; confirmed by Cassini.'
 FROM book_record r WHERE book_id IN (2924);
 UPDATE willem_sources SET book_id=950 WHERE book_id IN (2924);
 UPDATE book_source SET book_id=950 WHERE book_id IN (2924);
 UPDATE book_record SET publication_year=2003,isbn='9782842250669',notes=concat_ws(E'\n',notes,'Duplicate 2924 merged. University library catalogues identify the Cassini print edition as 2003. Cassini confirms ISBN 9782842250669.') WHERE book_id=950;
 DELETE FROM book_record WHERE book_id IN (2924);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE willem_sources) UNION ALL (TABLE willem_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE willem_holdings) UNION ALL (TABLE willem_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE willem_deps) UNION ALL (TABLE willem_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE willem_imports) UNION ALL (TABLE willem_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE willem_authors) UNION ALL (TABLE willem_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>950 EXCEPT ALL TABLE willem_books)
     UNION ALL (TABLE willem_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>950))
 THEN RAISE EXCEPTION 'Willem merge changed protected records'; END IF;
END $$;








