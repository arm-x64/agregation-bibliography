LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE merkin_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE merkin_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE merkin_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2811,804);
CREATE TEMP TABLE merkin_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2811);
CREATE TEMP TABLE merkin_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE merkin_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2811,804) AND authors='David R. MERKIN' AND publisher='Springer'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='introductiontothetheoryofstability'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=804 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2811) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (804,2811))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (804,2811) AND author_id=647 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2811,804))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2811,804))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2811,804))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=804 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2811,804) OR prerequisite_id IN (2811,804))
 THEN RAISE EXCEPTION 'Unexpected Merkin group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,804,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Springer edition, 1997, according to university library catalogues; confirmed by Springer.'
 FROM book_record r WHERE book_id IN (2811);
 UPDATE merkin_sources SET book_id=804 WHERE book_id IN (2811);
 UPDATE book_source SET book_id=804 WHERE book_id IN (2811);
 UPDATE book_record SET publication_year=1997,notes=concat_ws(E'\n',notes,'Duplicate 2811 merged. University library catalogues identify the Springer print edition as 1997. The university catalogue confirms ISBN 9782130392149.') WHERE book_id=804;
 DELETE FROM book_record WHERE book_id IN (2811);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE merkin_sources) UNION ALL (TABLE merkin_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE merkin_holdings) UNION ALL (TABLE merkin_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE merkin_deps) UNION ALL (TABLE merkin_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE merkin_imports) UNION ALL (TABLE merkin_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE merkin_authors) UNION ALL (TABLE merkin_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>804 EXCEPT ALL TABLE merkin_books)
     UNION ALL (TABLE merkin_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>804))
 THEN RAISE EXCEPTION 'Merkin merge changed protected records'; END IF;
END $$;









