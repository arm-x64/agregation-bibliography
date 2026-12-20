LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE combes_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE combes_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE combes_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (588,1493);
CREATE TEMP TABLE combes_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (588);
CREATE TEMP TABLE combes_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE combes_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (588,1493) AND authors='François COMBES' AND publisher='Bréal'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='algèbreetgéométrie'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=1493 AND isbn IS NULL AND publication_year=1998)
           OR (book_id IN (588) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (588,1493))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (588,1493) AND author_id=215 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (588,1493))<>11
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (588,1493))<>11
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (588,1493))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=588 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (588,1493) OR prerequisite_id IN (588,1493))
 THEN RAISE EXCEPTION 'Unexpected Combes group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1493,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Matching title, author and publisher. The CST library identifies the 1998 Bréal book.'
 FROM book_record r WHERE book_id IN (588);
 UPDATE combes_sources SET book_id=1493 WHERE book_id IN (588);
 UPDATE book_source SET book_id=1493 WHERE book_id IN (588);
 UPDATE combes_holdings SET book_id=1493 WHERE book_id=588;
 UPDATE book_availability SET book_id=1493 WHERE book_id=588;
 UPDATE book_record SET notes=concat_ws(E'\n',notes,'Duplicate 588 merged. The CST library identifies the 1998 Bréal book.') WHERE book_id=1493;
 DELETE FROM book_record WHERE book_id IN (588);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE combes_sources) UNION ALL (TABLE combes_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE combes_holdings) UNION ALL (TABLE combes_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE combes_deps) UNION ALL (TABLE combes_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE combes_imports) UNION ALL (TABLE combes_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE combes_authors) UNION ALL (TABLE combes_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>1493 EXCEPT ALL TABLE combes_books)
     UNION ALL (TABLE combes_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>1493))
 THEN RAISE EXCEPTION 'Combes merge changed protected records'; END IF;
END $$;


