LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE malliavin_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE malliavin_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE malliavin_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2799,792);
CREATE TEMP TABLE malliavin_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2799);
CREATE TEMP TABLE malliavin_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE malliavin_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2799,792) AND authors='Paul MALLIAVIN' AND publisher='Hermann'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='géométriedifférentielleintrinsèque'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=792 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2799) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (792,2799))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (792,2799) AND author_id=613 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2799,792))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2799,792))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2799,792))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=792 AND location_id=1 AND copies=2)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2799,792) OR prerequisite_id IN (2799,792))
 THEN RAISE EXCEPTION 'Unexpected Malliavin group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,792,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Hermann edition, 1972, according to university library catalogues; confirmed by the BnF and the university catalogue.'
 FROM book_record r WHERE book_id IN (2799);
 UPDATE malliavin_sources SET book_id=792 WHERE book_id IN (2799);
 UPDATE book_source SET book_id=792 WHERE book_id IN (2799);
 UPDATE book_record SET publication_year=1972,isbn='9782705656966',notes=concat_ws(E'\n',notes,'Duplicate 2799 merged. University library catalogues identify the Hermann print edition as 1972. The BnF and Sétif university catalogue confirm ISBN 9782705656966.') WHERE book_id=792;
 DELETE FROM book_record WHERE book_id IN (2799);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE malliavin_sources) UNION ALL (TABLE malliavin_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE malliavin_holdings) UNION ALL (TABLE malliavin_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE malliavin_deps) UNION ALL (TABLE malliavin_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE malliavin_imports) UNION ALL (TABLE malliavin_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE malliavin_authors) UNION ALL (TABLE malliavin_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>792 EXCEPT ALL TABLE malliavin_books)
     UNION ALL (TABLE malliavin_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>792))
 THEN RAISE EXCEPTION 'Malliavin merge changed protected records'; END IF;
END $$;







