LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE moisan_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE moisan_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE moisan_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2822,815);
CREATE TEMP TABLE moisan_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2822);
CREATE TEMP TABLE moisan_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE moisan_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2822,815) AND authors='Jacques MOISAN; André VERNOTTE; Nicolas TOSEL' AND publisher='Ellipses'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='exercicescorrigésdemathématiquesspécialesanalysesuitesetsériesdefonctions'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=815 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2822) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (815,2822))<>6
 OR (SELECT count(*) FROM book_author WHERE book_id IN (815,2822) AND ((author_id=661 AND position=1) OR (author_id=965 AND position=2) OR (author_id=946 AND position=3)))<>6
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2822,815))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2822,815))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2822,815))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=815 AND location_id=1 AND copies=2)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2822,815) OR prerequisite_id IN (2822,815))
 THEN RAISE EXCEPTION 'Unexpected Moisan–Vernotte–Tosel group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,815,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Ellipses edition, 1992, according to university library catalogues; ISBN 9782729892937 verified in Ellipses.'
 FROM book_record r WHERE book_id IN (2822);
 UPDATE moisan_sources SET book_id=815 WHERE book_id IN (2822);
 UPDATE book_source SET book_id=815 WHERE book_id IN (2822);
 UPDATE book_record SET publication_year=1992,isbn='9782729892937',notes=concat_ws(E'\n',notes,'Duplicate 2822 merged. University library catalogues identify the Ellipses print edition as 1992. Ellipses confirms ISBN 9782729892937.') WHERE book_id=815;
 DELETE FROM book_record WHERE book_id IN (2822);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE moisan_sources) UNION ALL (TABLE moisan_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE moisan_holdings) UNION ALL (TABLE moisan_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE moisan_deps) UNION ALL (TABLE moisan_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE moisan_imports) UNION ALL (TABLE moisan_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE moisan_authors) UNION ALL (TABLE moisan_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>815 EXCEPT ALL TABLE moisan_books)
     UNION ALL (TABLE moisan_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>815))
 THEN RAISE EXCEPTION 'Moisan–Vernotte–Tosel merge changed protected records'; END IF;
END $$;






