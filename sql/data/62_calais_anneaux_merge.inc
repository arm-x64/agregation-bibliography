LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE calais_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE calais_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE calais_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2607,1034);
CREATE TEMP TABLE calais_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2607);
CREATE TEMP TABLE calais_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE calais_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2607,1034) AND authors='Josette CALAIS' AND publisher='PUF'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='élémentsdethéoriedesanneaux'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=1034 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2607) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (1034,2607))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (1034,2607) AND author_id=157 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2607,1034))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2607,1034))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2607,1034))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=1034 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2607,1034) OR prerequisite_id IN (2607,1034))
 THEN RAISE EXCEPTION 'Unexpected Calais group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1034,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed PUF edition, 2002, according to university library catalogues; confirmed by PUF.'
 FROM book_record r WHERE book_id IN (2607);
 UPDATE calais_sources SET book_id=1034 WHERE book_id IN (2607);
 UPDATE book_source SET book_id=1034 WHERE book_id IN (2607);
 UPDATE book_record SET publication_year=2002,isbn='9782130523529',notes=concat_ws(E'\n',notes,'Duplicate 2607 merged. University library catalogues identify the PUF print edition as 2002. The university catalogue confirms ISBN 9782130523529.') WHERE book_id=1034;
 DELETE FROM book_record WHERE book_id IN (2607);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE calais_sources) UNION ALL (TABLE calais_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE calais_holdings) UNION ALL (TABLE calais_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE calais_deps) UNION ALL (TABLE calais_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE calais_imports) UNION ALL (TABLE calais_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE calais_authors) UNION ALL (TABLE calais_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>1034 EXCEPT ALL TABLE calais_books)
     UNION ALL (TABLE calais_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>1034))
 THEN RAISE EXCEPTION 'Calais merge changed protected records'; END IF;
END $$;









