LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE goblot_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE goblot_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE goblot_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2705,682);
CREATE TEMP TABLE goblot_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2705);
CREATE TEMP TABLE goblot_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE goblot_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2705,682) AND authors='Rémi GOBLOT' AND publisher='Masson'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='algèbrecommutative'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=682 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2705) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (682,2705))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (682,2705) AND author_id=400 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2705,682))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2705,682))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2705,682))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=682 AND location_id=1 AND copies=2)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2705,682) OR prerequisite_id IN (2705,682))
 THEN RAISE EXCEPTION 'Unexpected Goblot group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,682,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Cassini edition, 1996, according to university library catalogues; confirmed by Cassini.'
 FROM book_record r WHERE book_id IN (2705);
 UPDATE goblot_sources SET book_id=682 WHERE book_id IN (2705);
 UPDATE book_source SET book_id=682 WHERE book_id IN (2705);
 UPDATE book_record SET publication_year=1996,isbn='9782225853081',notes=concat_ws(E'\n',notes,'Duplicate 2705 merged. University library catalogues identify the Cassini print edition as 1996. The university catalogue confirms ISBN 9782225853081.') WHERE book_id=682;
 DELETE FROM book_record WHERE book_id IN (2705);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE goblot_sources) UNION ALL (TABLE goblot_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE goblot_holdings) UNION ALL (TABLE goblot_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE goblot_deps) UNION ALL (TABLE goblot_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE goblot_imports) UNION ALL (TABLE goblot_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE goblot_authors) UNION ALL (TABLE goblot_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>682 EXCEPT ALL TABLE goblot_books)
     UNION ALL (TABLE goblot_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>682))
 THEN RAISE EXCEPTION 'Goblot merge changed protected records'; END IF;
END $$;









