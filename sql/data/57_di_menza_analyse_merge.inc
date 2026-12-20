LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE di_menza_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE di_menza_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE di_menza_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (614,2039);
CREATE TEMP TABLE di_menza_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (614);
CREATE TEMP TABLE di_menza_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE di_menza_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (614,2039) AND authors='Laurent DI MENZA' AND publisher='Cassini'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='analysenumériquedeséquationsauxdérivéespartielles'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=2039 AND isbn IS NULL AND publication_year=2009)
           OR (book_id IN (614) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (614,2039))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (614,2039) AND author_id=283 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (614,2039))<>3
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (614,2039))<>3
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (614,2039))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=614 AND location_id=1 AND copies=2)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (614,2039) OR prerequisite_id IN (614,2039))
 THEN RAISE EXCEPTION 'Unexpected Di Menza group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,2039,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Matching title, author and publisher. Cassini confirms the 2009 printed book, ISBN 9782842250737.'
 FROM book_record r WHERE book_id IN (614);
 UPDATE di_menza_sources SET book_id=2039 WHERE book_id IN (614);
 UPDATE book_source SET book_id=2039 WHERE book_id IN (614);
 UPDATE di_menza_holdings SET book_id=2039 WHERE book_id=614;
 UPDATE book_availability SET book_id=2039 WHERE book_id=614;
 UPDATE book_record SET isbn='9782842250737',notes=concat_ws(E'\n',notes,'Duplicate 614 merged. The CST library identifies the 2009 Cassini book.') WHERE book_id=2039;
 DELETE FROM book_record WHERE book_id IN (614);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE di_menza_sources) UNION ALL (TABLE di_menza_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE di_menza_holdings) UNION ALL (TABLE di_menza_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE di_menza_deps) UNION ALL (TABLE di_menza_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE di_menza_imports) UNION ALL (TABLE di_menza_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE di_menza_authors) UNION ALL (TABLE di_menza_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>2039 EXCEPT ALL TABLE di_menza_books)
     UNION ALL (TABLE di_menza_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>2039))
 THEN RAISE EXCEPTION 'Di Menza merge changed protected records'; END IF;
END $$;




