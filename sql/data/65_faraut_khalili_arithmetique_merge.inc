LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE faraut_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE faraut_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE faraut_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2680,647);
CREATE TEMP TABLE faraut_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2680);
CREATE TEMP TABLE faraut_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE faraut_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2680,647) AND authors='Jacques FARAUT; Elisabeth KHALILI' AND publisher='Ellipses'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='arithmétiquecoursexercicesettravauxpratiquessurmicroordinateur'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=647 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2680) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (647,2680))<>4
 OR (SELECT count(*) FROM book_author WHERE book_id IN (647,2680) AND ((author_id=338 AND position=1) OR (author_id=506 AND position=2)))<>4
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2680,647))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2680,647))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2680,647))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=647 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2680,647) OR prerequisite_id IN (2680,647))
 THEN RAISE EXCEPTION 'Unexpected Faraut–Khalili group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,647,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Ellipses edition, 1990, according to university library catalogues; confirmed by Ellipses.'
 FROM book_record r WHERE book_id IN (2680);
 UPDATE faraut_sources SET book_id=647 WHERE book_id IN (2680);
 UPDATE book_source SET book_id=647 WHERE book_id IN (2680);
 UPDATE book_record SET publication_year=1990,isbn='9782729890124',notes=concat_ws(E'\n',notes,'Duplicate 2680 merged. University library catalogues identify the Ellipses print edition as 1990. The university catalogue confirms ISBN 9782729890124.') WHERE book_id=647;
 DELETE FROM book_record WHERE book_id IN (2680);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE faraut_sources) UNION ALL (TABLE faraut_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE faraut_holdings) UNION ALL (TABLE faraut_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE faraut_deps) UNION ALL (TABLE faraut_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE faraut_imports) UNION ALL (TABLE faraut_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE faraut_authors) UNION ALL (TABLE faraut_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>647 EXCEPT ALL TABLE faraut_books)
     UNION ALL (TABLE faraut_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>647))
 THEN RAISE EXCEPTION 'Faraut–Khalili merge changed protected records'; END IF;
END $$;









