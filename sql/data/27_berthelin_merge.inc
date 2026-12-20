LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE berthelin_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE berthelin_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE berthelin_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (515,1443);
CREATE TEMP TABLE berthelin_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (515);
CREATE TEMP TABLE berthelin_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE berthelin_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (515,1443) AND authors='Florent BERTHELIN' AND publisher='Cassini'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='équationsdifférentielles'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=1443 AND isbn IS NULL AND publication_year=2017)
           OR (book_id IN (515) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (515,1443))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (515,1443) AND author_id=101 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (515,1443))<>6
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (515,1443))<>6
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (515,1443))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=515 AND location_id=1 AND copies=3)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (515,1443) OR prerequisite_id IN (515,1443))
 THEN RAISE EXCEPTION 'Unexpected Berthelin group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1443,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Matching title, author and publisher. Cassini confirms the 2017 publication and ISBN 9782842252298.'
 FROM book_record r WHERE book_id IN (515);
 UPDATE berthelin_sources SET book_id=1443 WHERE book_id IN (515);
 UPDATE book_source SET book_id=1443 WHERE book_id IN (515);
 UPDATE berthelin_holdings SET book_id=1443 WHERE book_id=515;
 UPDATE book_availability SET book_id=1443 WHERE book_id=515;
 UPDATE book_record SET isbn='9782842252298',notes=concat_ws(E'\n',notes,'Duplicate 515 merged. Cassini confirms the 2017 publication and ISBN 9782842252298.') WHERE book_id=1443;
 DELETE FROM book_record WHERE book_id IN (515);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE berthelin_sources) UNION ALL (TABLE berthelin_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE berthelin_holdings) UNION ALL (TABLE berthelin_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE berthelin_deps) UNION ALL (TABLE berthelin_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE berthelin_imports) UNION ALL (TABLE berthelin_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE berthelin_authors) UNION ALL (TABLE berthelin_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>1443 EXCEPT ALL TABLE berthelin_books)
     UNION ALL (TABLE berthelin_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>1443))
 THEN RAISE EXCEPTION 'Berthelin merge changed protected records'; END IF;
END $$;

