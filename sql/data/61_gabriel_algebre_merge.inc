LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE gabriel_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE gabriel_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE gabriel_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2700,671);
CREATE TEMP TABLE gabriel_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2700);
CREATE TEMP TABLE gabriel_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE gabriel_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2700,671) AND authors='Pierre GABRIEL' AND publisher='Cassini'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='matricesgéométriealgèbrelinéaire'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=671 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2700) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (671,2700))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (671,2700) AND author_id=372 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2700,671))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2700,671))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2700,671))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=671 AND location_id=1 AND copies=3)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2700,671) OR prerequisite_id IN (2700,671))
 THEN RAISE EXCEPTION 'Unexpected Gabriel group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,671,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Cassini edition, 2001, according to university library catalogues; confirmed by Cassini.'
 FROM book_record r WHERE book_id IN (2700);
 UPDATE gabriel_sources SET book_id=671 WHERE book_id IN (2700);
 UPDATE book_source SET book_id=671 WHERE book_id IN (2700);
 UPDATE book_record SET publication_year=2001,isbn='9782842250188',notes=concat_ws(E'\n',notes,'Duplicate 2700 merged. University library catalogues identify the Cassini print edition as 2001. The university catalogue confirms ISBN 9782842250188.') WHERE book_id=671;
 DELETE FROM book_record WHERE book_id IN (2700);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE gabriel_sources) UNION ALL (TABLE gabriel_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE gabriel_holdings) UNION ALL (TABLE gabriel_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE gabriel_deps) UNION ALL (TABLE gabriel_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE gabriel_imports) UNION ALL (TABLE gabriel_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE gabriel_authors) UNION ALL (TABLE gabriel_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>671 EXCEPT ALL TABLE gabriel_books)
     UNION ALL (TABLE gabriel_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>671))
 THEN RAISE EXCEPTION 'Gabriel merge changed protected records'; END IF;
END $$;









