LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE allouche_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE allouche_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE allouche_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2535,452);
CREATE TEMP TABLE allouche_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2535);
CREATE TEMP TABLE allouche_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE allouche_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2535,452) AND authors='Jean-Paul ALLOUCHE; Jeffrey SHALLIT' AND publisher='Cambridge'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='automaticsequencestheoryapplicationsgeneralizations'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=452 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2535) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (452,2535))<>4
 OR (SELECT count(*) FROM book_author WHERE book_id IN (452,2535) AND ((author_id=19 AND position=1) OR (author_id=880 AND position=2)))<>4
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2535,452))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2535,452))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2535,452))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=452 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2535,452) OR prerequisite_id IN (2535,452))
 THEN RAISE EXCEPTION 'Unexpected Allouche–Shallit group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,452,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Matching title, author and publisher. Cambridge confirms the 2003 hardback and ISBN 9780521823326.'
 FROM book_record r WHERE book_id IN (2535);
 UPDATE allouche_sources SET book_id=452 WHERE book_id IN (2535);
 UPDATE book_source SET book_id=452 WHERE book_id IN (2535);
 UPDATE book_record SET isbn='9780521823326',publication_year=2003,notes=concat_ws(E'\n',notes,'Duplicate 2535 merged. Cambridge confirms the 2003 hardback and ISBN 9780521823326.') WHERE book_id=452;
 DELETE FROM book_record WHERE book_id IN (2535);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE allouche_sources) UNION ALL (TABLE allouche_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE allouche_holdings) UNION ALL (TABLE allouche_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE allouche_deps) UNION ALL (TABLE allouche_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE allouche_imports) UNION ALL (TABLE allouche_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE allouche_authors) UNION ALL (TABLE allouche_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>452 EXCEPT ALL TABLE allouche_books)
     UNION ALL (TABLE allouche_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>452))
 THEN RAISE EXCEPTION 'Allouche–Shallit merge changed protected records'; END IF;
END $$;


