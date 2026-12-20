LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE audin_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE audin_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE audin_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2563,485);
CREATE TEMP TABLE audin_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2563);
CREATE TEMP TABLE audin_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE audin_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2563,485) AND authors='Michèle AUDIN' AND publisher='Belin'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='géométriedelalicenceàlagrégation'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=485 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2563) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (485,2563))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (485,2563) AND author_id=45 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2563,485))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2563,485))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2563,485))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=485 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2563,485) OR prerequisite_id IN (2563,485))
 THEN RAISE EXCEPTION 'Unexpected Audin group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,485,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Belin edition, 1998, according to university library catalogues; distinct from the Springer English translation.'
 FROM book_record r WHERE book_id IN (2563);
 UPDATE audin_sources SET book_id=485 WHERE book_id IN (2563);
 UPDATE book_source SET book_id=485 WHERE book_id IN (2563);
 UPDATE book_record SET publication_year=1998,notes=concat_ws(E'\n',notes,'Duplicate 2563 merged. University library catalogues identify the Belin print edition as 1998. No ISBN assigned.') WHERE book_id=485;
 DELETE FROM book_record WHERE book_id IN (2563);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE audin_sources) UNION ALL (TABLE audin_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE audin_holdings) UNION ALL (TABLE audin_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE audin_deps) UNION ALL (TABLE audin_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE audin_imports) UNION ALL (TABLE audin_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE audin_authors) UNION ALL (TABLE audin_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>485 EXCEPT ALL TABLE audin_books)
     UNION ALL (TABLE audin_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>485))
 THEN RAISE EXCEPTION 'Audin merge changed protected records'; END IF;
END $$;




