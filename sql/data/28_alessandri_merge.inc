LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE alessandri_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE alessandri_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE alessandri_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (449,1479,2534);
CREATE TEMP TABLE alessandri_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (449,2534);
CREATE TEMP TABLE alessandri_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE alessandri_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (449,1479,2534) AND authors='Michel ALESSANDRI' AND publisher='Dunod'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='thèmesdegéométrie'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=1479 AND isbn IS NULL AND publication_year=1999)
           OR (book_id IN (449,2534) AND isbn IS NULL AND publication_year IS NULL)))<>3
 OR (SELECT count(*) FROM book_author WHERE book_id IN (449,1479,2534))<>3
 OR (SELECT count(*) FROM book_author WHERE book_id IN (449,1479,2534) AND author_id=16 AND position=1)<>3
 OR (SELECT count(*) FROM book_source WHERE book_id IN (449,1479,2534))<>8
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (449,1479,2534))<>8
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (449,1479,2534))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=449 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (449,1479,2534) OR prerequisite_id IN (449,1479,2534))
 THEN RAISE EXCEPTION 'Unexpected Alessandri group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1479,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Matching title, author and publisher. Publimath identifies the 1999 Dunod book, ISBN-10 2100045563.'
 FROM book_record r WHERE book_id IN (449,2534);
 UPDATE alessandri_sources SET book_id=1479 WHERE book_id IN (449,2534);
 UPDATE book_source SET book_id=1479 WHERE book_id IN (449,2534);
 UPDATE alessandri_holdings SET book_id=1479 WHERE book_id=449;
 UPDATE book_availability SET book_id=1479 WHERE book_id=449;
 UPDATE book_record SET isbn='9782100045563', notes=concat_ws(E'\n',notes,'Duplicates 449 and 2534 merged. Publimath records ISBN-10 2100045563 for the 1999 Dunod book; original undated citations are preserved.') WHERE book_id=1479;
 DELETE FROM book_record WHERE book_id IN (449,2534);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE alessandri_sources) UNION ALL (TABLE alessandri_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE alessandri_holdings) UNION ALL (TABLE alessandri_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE alessandri_deps) UNION ALL (TABLE alessandri_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE alessandri_imports) UNION ALL (TABLE alessandri_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE alessandri_authors) UNION ALL (TABLE alessandri_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>1479 EXCEPT ALL TABLE alessandri_books)
     UNION ALL (TABLE alessandri_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>1479))
 THEN RAISE EXCEPTION 'Alessandri merge changed protected records'; END IF;
END $$;

