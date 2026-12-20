LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE bon_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE bon_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE bon_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2592,525);
CREATE TEMP TABLE bon_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2592);
CREATE TEMP TABLE bon_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE bon_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2592,525) AND authors='Jean-Louis BON' AND publisher='Masson'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='fiabilitédessystèmes'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=525 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2592) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (525,2592))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (525,2592) AND author_id=118 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2592,525))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2592,525))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2592,525))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=525 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2592,525) OR prerequisite_id IN (2592,525))
 THEN RAISE EXCEPTION 'Unexpected Bon group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,525,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Masson edition, 1995, according to university library catalogues; ISBN 9782225849923 verified by the university library catalogue.'
 FROM book_record r WHERE book_id IN (2592);
 UPDATE bon_sources SET book_id=525 WHERE book_id IN (2592);
 UPDATE book_source SET book_id=525 WHERE book_id IN (2592);
 UPDATE book_record SET publication_year=1995,isbn='9782225849923',notes=concat_ws(E'\n',notes,'Duplicate 2592 merged. University library catalogues identify the Masson print edition as 1995. The university library catalogue confirms ISBN 9782225849923.') WHERE book_id=525;
 DELETE FROM book_record WHERE book_id IN (2592);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE bon_sources) UNION ALL (TABLE bon_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE bon_holdings) UNION ALL (TABLE bon_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE bon_deps) UNION ALL (TABLE bon_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE bon_imports) UNION ALL (TABLE bon_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE bon_authors) UNION ALL (TABLE bon_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>525 EXCEPT ALL TABLE bon_books)
     UNION ALL (TABLE bon_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>525))
 THEN RAISE EXCEPTION 'Bon merge changed protected records'; END IF;
END $$;





