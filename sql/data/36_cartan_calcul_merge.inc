LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE cartan_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE cartan_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE cartan_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2611,556);
CREATE TEMP TABLE cartan_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2611);
CREATE TEMP TABLE cartan_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE cartan_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2611,556) AND authors='Henri CARTAN' AND publisher='Hermann'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='calculdifférentiel1971'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=556 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2611) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (556,2611))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (556,2611) AND author_id=166 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2611,556))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2611,556))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2611,556))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=556 AND location_id=1 AND copies=5)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2611,556) OR prerequisite_id IN (2611,556))
 THEN RAISE EXCEPTION 'Unexpected Cartan group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,556,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Hermann edition, 1971, according to university library catalogues; both citations specify the year in the title. Do not assign the English translation ISBN.'
 FROM book_record r WHERE book_id IN (2611);
 UPDATE cartan_sources SET book_id=556 WHERE book_id IN (2611);
 UPDATE book_source SET book_id=556 WHERE book_id IN (2611);
 UPDATE book_record SET title='Calcul différentiel',publication_year=1971,notes=concat_ws(E'\n',notes,'Duplicate 2611 merged. University library catalogues identify the Hermann print edition as 1971. No ISBN assigned.') WHERE book_id=556;
 DELETE FROM book_record WHERE book_id IN (2611);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE cartan_sources) UNION ALL (TABLE cartan_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE cartan_holdings) UNION ALL (TABLE cartan_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE cartan_deps) UNION ALL (TABLE cartan_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE cartan_imports) UNION ALL (TABLE cartan_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE cartan_authors) UNION ALL (TABLE cartan_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>556 EXCEPT ALL TABLE cartan_books)
     UNION ALL (TABLE cartan_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>556))
 THEN RAISE EXCEPTION 'Cartan merge changed protected records'; END IF;
END $$;





