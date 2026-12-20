LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE arnold_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE arnold_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE arnold_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2558,478);
CREATE TEMP TABLE arnold_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2558);
CREATE TEMP TABLE arnold_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE arnold_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2558,478) AND authors='Vladimir ARNOLD' AND publisher='MIR'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='chapitresupplémentairedelathéoriedeséquationsdifférentiellesordinaires'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=478 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2558) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (478,2558))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (478,2558) AND author_id=34 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2558,478))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2558,478))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2558,478))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=478 AND location_id=1 AND copies=2)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2558,478) OR prerequisite_id IN (2558,478))
 THEN RAISE EXCEPTION 'Unexpected Arnold group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,478,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed MIR edition, 1980, according to university library catalogues; the same title and publisher appear in both citations.'
 FROM book_record r WHERE book_id IN (2558);
 UPDATE arnold_sources SET book_id=478 WHERE book_id IN (2558);
 UPDATE book_source SET book_id=478 WHERE book_id IN (2558);
 UPDATE book_record SET title='Chapitres supplémentaires de la théorie des équations différentielles ordinaires',publication_year=1980,notes=concat_ws(E'\n',notes,'Duplicate 2558 merged. University library catalogues identify the MIR print edition as 1980. No ISBN assigned.') WHERE book_id=478;
 DELETE FROM book_record WHERE book_id IN (2558);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE arnold_sources) UNION ALL (TABLE arnold_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE arnold_holdings) UNION ALL (TABLE arnold_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE arnold_deps) UNION ALL (TABLE arnold_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE arnold_imports) UNION ALL (TABLE arnold_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE arnold_authors) UNION ALL (TABLE arnold_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>478 EXCEPT ALL TABLE arnold_books)
     UNION ALL (TABLE arnold_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>478))
 THEN RAISE EXCEPTION 'Arnold merge changed protected records'; END IF;
END $$;





