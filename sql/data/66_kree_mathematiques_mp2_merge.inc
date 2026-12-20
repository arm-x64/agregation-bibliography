LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE kree_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE kree_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE kree_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2762,747);
CREATE TEMP TABLE kree_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2762);
CREATE TEMP TABLE kree_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE kree_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2762,747) AND authors='Paul KRÉE' AND publisher='Dunod'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='introductionauxmathématiquesetàleursapplicationsfondamentalesmp2'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=747 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2762) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (747,2762))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (747,2762) AND author_id=524 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2762,747))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2762,747))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2762,747))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=747 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2762,747) OR prerequisite_id IN (2762,747))
 THEN RAISE EXCEPTION 'Unexpected Krée group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,747,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Dunod edition, 1969, according to university library catalogues; confirmed by Dunod.'
 FROM book_record r WHERE book_id IN (2762);
 UPDATE kree_sources SET book_id=747 WHERE book_id IN (2762);
 UPDATE book_source SET book_id=747 WHERE book_id IN (2762);
 UPDATE book_record SET publication_year=1969,notes=concat_ws(E'\n',notes,'Duplicate 2762 merged. University library catalogues identify the Dunod print edition as 1969. The university catalogue confirms ISBN 9782130392149.') WHERE book_id=747;
 DELETE FROM book_record WHERE book_id IN (2762);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE kree_sources) UNION ALL (TABLE kree_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE kree_holdings) UNION ALL (TABLE kree_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE kree_deps) UNION ALL (TABLE kree_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE kree_imports) UNION ALL (TABLE kree_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE kree_authors) UNION ALL (TABLE kree_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>747 EXCEPT ALL TABLE kree_books)
     UNION ALL (TABLE kree_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>747))
 THEN RAISE EXCEPTION 'Krée merge changed protected records'; END IF;
END $$;









