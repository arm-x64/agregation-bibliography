LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE ghidaglia_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE ghidaglia_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE ghidaglia_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2704,680);
CREATE TEMP TABLE ghidaglia_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2704);
CREATE TEMP TABLE ghidaglia_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE ghidaglia_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2704,680) AND authors='Jean-Michel GHIDAGLIA' AND publisher='Springer'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='petitsproblèmesdanalyse'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=680 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2704) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (680,2704))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (680,2704) AND author_id=392 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2704,680))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2704,680))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2704,680))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=680 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2704,680) OR prerequisite_id IN (2704,680))
 THEN RAISE EXCEPTION 'Unexpected Ghidaglia group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,680,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Springer edition, 1999, according to university library catalogues; confirmed by the BnF print record; digital records excluded.'
 FROM book_record r WHERE book_id IN (2704);
 UPDATE ghidaglia_sources SET book_id=680 WHERE book_id IN (2704);
 UPDATE book_source SET book_id=680 WHERE book_id IN (2704);
 UPDATE book_record SET publication_year=1999,isbn='9783540640745',notes=concat_ws(E'\n',notes,'Duplicate 2704 merged. University library catalogues identify the Springer print edition as 1999. The BnF gives ISBN 9783540640745.') WHERE book_id=680;
 DELETE FROM book_record WHERE book_id IN (2704);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE ghidaglia_sources) UNION ALL (TABLE ghidaglia_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE ghidaglia_holdings) UNION ALL (TABLE ghidaglia_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE ghidaglia_deps) UNION ALL (TABLE ghidaglia_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE ghidaglia_imports) UNION ALL (TABLE ghidaglia_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE ghidaglia_authors) UNION ALL (TABLE ghidaglia_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>680 EXCEPT ALL TABLE ghidaglia_books)
     UNION ALL (TABLE ghidaglia_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>680))
 THEN RAISE EXCEPTION 'Ghidaglia merge changed protected records'; END IF;
END $$;









