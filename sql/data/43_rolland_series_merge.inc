LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE rolland_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE rolland_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE rolland_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2866,878);
CREATE TEMP TABLE rolland_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2866);
CREATE TEMP TABLE rolland_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE rolland_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2866,878) AND authors='Robert ROLLAND' AND publisher='Cédic/Nathan'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='théoriedesséries2sériesentières'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=878 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2866) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (878,2866))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (878,2866) AND author_id=808 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2866,878))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2866,878))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2866,878))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=878 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2866,878) OR prerequisite_id IN (2866,878))
 THEN RAISE EXCEPTION 'Unexpected Rolland group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,878,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Cédic/Nathan edition, 1979, according to university library catalogues; the author confirms volume 2, ISBN-10 271240713X.'
 FROM book_record r WHERE book_id IN (2866);
 UPDATE rolland_sources SET book_id=878 WHERE book_id IN (2866);
 UPDATE book_source SET book_id=878 WHERE book_id IN (2866);
 UPDATE book_record SET publication_year=1979,isbn='9782712407131',notes=concat_ws(E'\n',notes,'Duplicate 2866 merged. University library catalogues identify the Cédic/Nathan print edition as 1979. The author confirms ISBN-10 271240713X and notes collaboration from Yves Chevallard; volume 1 is separate.') WHERE book_id=878;
 DELETE FROM book_record WHERE book_id IN (2866);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE rolland_sources) UNION ALL (TABLE rolland_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE rolland_holdings) UNION ALL (TABLE rolland_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE rolland_deps) UNION ALL (TABLE rolland_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE rolland_imports) UNION ALL (TABLE rolland_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE rolland_authors) UNION ALL (TABLE rolland_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>878 EXCEPT ALL TABLE rolland_books)
     UNION ALL (TABLE rolland_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>878))
 THEN RAISE EXCEPTION 'Rolland merge changed protected records'; END IF;
END $$;






