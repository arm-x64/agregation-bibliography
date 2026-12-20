LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE selberherr_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE selberherr_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE selberherr_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2887,912);
CREATE TEMP TABLE selberherr_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2887);
CREATE TEMP TABLE selberherr_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE selberherr_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2887,912) AND authors='Siegfried SELBERHERR; Hannes STIPPEL; Ernst STRASSER' AND publisher='Springer'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='simulationofsemiconductordevicesandprocesses'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=912 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2887) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (912,2887))<>6
 OR (SELECT count(*) FROM book_author WHERE book_id IN (912,2887) AND ((author_id=873 AND position=1) OR (author_id=908 AND position=2) OR (author_id=913 AND position=3)))<>6
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2887,912))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2887,912))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2887,912))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=912 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2887,912) OR prerequisite_id IN (2887,912))
 THEN RAISE EXCEPTION 'Unexpected Selberherr–Stippel–Strasser group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,912,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Springer edition, 1993, according to university library catalogues; confirmed by Springer.'
 FROM book_record r WHERE book_id IN (2887);
 UPDATE selberherr_sources SET book_id=912 WHERE book_id IN (2887);
 UPDATE book_source SET book_id=912 WHERE book_id IN (2887);
 UPDATE book_record SET publication_year=1993,notes=concat_ws(E'\n',notes,'Duplicate 2887 merged. University library catalogues identify the Springer print edition as 1993. The university catalogue confirms ISBN 9782130392149.') WHERE book_id=912;
 DELETE FROM book_record WHERE book_id IN (2887);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE selberherr_sources) UNION ALL (TABLE selberherr_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE selberherr_holdings) UNION ALL (TABLE selberherr_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE selberherr_deps) UNION ALL (TABLE selberherr_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE selberherr_imports) UNION ALL (TABLE selberherr_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE selberherr_authors) UNION ALL (TABLE selberherr_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>912 EXCEPT ALL TABLE selberherr_books)
     UNION ALL (TABLE selberherr_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>912))
 THEN RAISE EXCEPTION 'Selberherr–Stippel–Strasser merge changed protected records'; END IF;
END $$;









