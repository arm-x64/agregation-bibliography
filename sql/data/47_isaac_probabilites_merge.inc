LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE isaac_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE isaac_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE isaac_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2748,729);
CREATE TEMP TABLE isaac_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2748);
CREATE TEMP TABLE isaac_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE isaac_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2748,729) AND authors='Richard ISAAC' AND publisher IN ('Vuibert Springer','Vuibert-Springer')
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='uneinitiationauxprobabilitéstradrmansuy'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=729 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2748) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (729,2748))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (729,2748) AND author_id=483 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2748,729))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2748,729))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2748,729))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=729 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2748,729) OR prerequisite_id IN (2748,729))
 THEN RAISE EXCEPTION 'Unexpected Isaac group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,729,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Both sources name the French translation by Roger Mansuy; print ISBN 9782711771691 is corroborated by two university catalogues, which differ on year (2005 / 2006).'
 FROM book_record r WHERE book_id IN (2748);
 UPDATE isaac_sources SET book_id=729 WHERE book_id IN (2748);
 UPDATE book_source SET book_id=729 WHERE book_id IN (2748);
 UPDATE book_record SET isbn='9782711771691',notes=concat_ws(E'\n',notes,'Duplicate 2748 merged. Both sources identify the French translation by Roger Mansuy. The catalogues give 2005 and 2006 for the same print ISBN; publication year remains unspecified.') WHERE book_id=729;
 DELETE FROM book_record WHERE book_id IN (2748);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE isaac_sources) UNION ALL (TABLE isaac_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE isaac_holdings) UNION ALL (TABLE isaac_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE isaac_deps) UNION ALL (TABLE isaac_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE isaac_imports) UNION ALL (TABLE isaac_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE isaac_authors) UNION ALL (TABLE isaac_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>729 EXCEPT ALL TABLE isaac_books)
     UNION ALL (TABLE isaac_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>729))
 THEN RAISE EXCEPTION 'Isaac merge changed protected records'; END IF;
END $$;







