LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE pommellet_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE pommellet_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE pommellet_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (847,1344,2850);
CREATE TEMP TABLE pommellet_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (847,2850);
CREATE TEMP TABLE pommellet_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE pommellet_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (847,1344,2850) AND authors='Alain POMMELLET' AND publisher='Ellipses'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='agrégationdemathématiquescoursdanalyse'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=1344 AND isbn='9782729894160' AND publication_year=1994)
           OR (book_id IN (847,2850) AND isbn IS NULL AND publication_year IS NULL)))<>3
 OR (SELECT count(*) FROM book_author WHERE book_id IN (847,1344,2850))<>3
 OR (SELECT count(*) FROM book_author WHERE book_id IN (847,1344,2850) AND author_id=748 AND position=1)<>3
 OR (SELECT count(*) FROM book_source WHERE book_id IN (847,1344,2850))<>4
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (847,1344,2850))<>4
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (847,1344,2850))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=847 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (847,1344,2850) OR prerequisite_id IN (847,1344,2850))
 THEN RAISE EXCEPTION 'Unexpected Pommellet group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1344,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Matching full title, author initial and publisher. Ellipses confirms Alain Pommellet, 1994, ISBN 9782729894160; original citation text is retained.'
 FROM book_record r WHERE book_id IN (847,2850);
 UPDATE pommellet_sources SET book_id=1344 WHERE book_id IN (847,2850);
 UPDATE book_source SET book_id=1344 WHERE book_id IN (847,2850);
 UPDATE pommellet_holdings SET book_id=1344 WHERE book_id=847;
 UPDATE book_availability SET book_id=1344 WHERE book_id=847;
 UPDATE book_record SET notes=concat_ws(E'\n',notes,'Duplicates 847 and 2850 merged. The publisher confirms Alain Pommellet; the André spelling remains in its original citation.') WHERE book_id=1344;
 DELETE FROM book_record WHERE book_id IN (847,2850);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE pommellet_sources) UNION ALL (TABLE pommellet_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE pommellet_holdings) UNION ALL (TABLE pommellet_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE pommellet_deps) UNION ALL (TABLE pommellet_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE pommellet_imports) UNION ALL (TABLE pommellet_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE pommellet_authors) UNION ALL (TABLE pommellet_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>1344 EXCEPT ALL TABLE pommellet_books)
     UNION ALL (TABLE pommellet_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>1344))
 THEN RAISE EXCEPTION 'Pommellet merge changed protected records'; END IF;
END $$;
