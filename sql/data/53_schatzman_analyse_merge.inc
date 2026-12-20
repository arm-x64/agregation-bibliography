LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE schatzman_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE schatzman_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE schatzman_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (905,3057);
CREATE TEMP TABLE schatzman_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (905);
CREATE TEMP TABLE schatzman_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE schatzman_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (905,3057) AND authors='Michelle SCHATZMAN' AND publisher='Dunod'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='analysenumériqueuneapprochemathématique'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=3057 AND isbn IS NULL AND publication_year=2004)
           OR (book_id IN (905) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (905,3057))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (905,3057) AND author_id=858 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (905,3057))<>3
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (905,3057))<>3
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (905,3057))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=905 AND location_id=1 AND copies=2)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (905,3057) OR prerequisite_id IN (905,3057))
 THEN RAISE EXCEPTION 'Unexpected Schatzman group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,3057,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Matching title, author and publisher. Dunod identifies the 2004 second edition, ISBN 9782100487325. The 1991 InterÉditions book is distinct.'
 FROM book_record r WHERE book_id IN (905);
 UPDATE schatzman_sources SET book_id=3057 WHERE book_id IN (905);
 UPDATE book_source SET book_id=3057 WHERE book_id IN (905);
 UPDATE schatzman_holdings SET book_id=3057 WHERE book_id=905;
 UPDATE book_availability SET book_id=3057 WHERE book_id=905;
 UPDATE book_record SET isbn='9782100487325',edition_label='2e édition',notes=concat_ws(E'\n',notes,'Duplicate 905 merged. The CST library identifies the 2004 Dunod book.') WHERE book_id=3057;
 DELETE FROM book_record WHERE book_id IN (905);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE schatzman_sources) UNION ALL (TABLE schatzman_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE schatzman_holdings) UNION ALL (TABLE schatzman_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE schatzman_deps) UNION ALL (TABLE schatzman_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE schatzman_imports) UNION ALL (TABLE schatzman_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE schatzman_authors) UNION ALL (TABLE schatzman_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>3057 EXCEPT ALL TABLE schatzman_books)
     UNION ALL (TABLE schatzman_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>3057))
 THEN RAISE EXCEPTION 'Schatzman merge changed protected records'; END IF;
END $$;



