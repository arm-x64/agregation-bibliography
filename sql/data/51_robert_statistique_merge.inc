LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE robert_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE robert_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE robert_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2865,877);
CREATE TEMP TABLE robert_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2865);
CREATE TEMP TABLE robert_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE robert_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2865,877) AND authors='Claudine ROBERT' AND publisher='Vuibert'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='contesetdécomptesdelastatistiqueuneinitiationparlexemple'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=877 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2865) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (877,2865))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (877,2865) AND author_id=800 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2865,877))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2865,877))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2865,877))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=877 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2865,877) OR prerequisite_id IN (2865,877))
 THEN RAISE EXCEPTION 'Unexpected Robert group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,877,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Vuibert edition, 2003, according to university library catalogues; confirmed by the contemporary APMEP review; distinct from the previous Diderot title.'
 FROM book_record r WHERE book_id IN (2865);
 UPDATE robert_sources SET book_id=877 WHERE book_id IN (2865);
 UPDATE book_source SET book_id=877 WHERE book_id IN (2865);
 UPDATE book_record SET publication_year=2003,isbn='9782711753208',notes=concat_ws(E'\n',notes,'Duplicate 2865 merged. University library catalogues identify the Vuibert print edition as 2003. The APMEP review gives ISBN 9782711753208.') WHERE book_id=877;
 DELETE FROM book_record WHERE book_id IN (2865);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE robert_sources) UNION ALL (TABLE robert_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE robert_holdings) UNION ALL (TABLE robert_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE robert_deps) UNION ALL (TABLE robert_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE robert_imports) UNION ALL (TABLE robert_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE robert_authors) UNION ALL (TABLE robert_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>877 EXCEPT ALL TABLE robert_books)
     UNION ALL (TABLE robert_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>877))
 THEN RAISE EXCEPTION 'Robert merge changed protected records'; END IF;
END $$;








