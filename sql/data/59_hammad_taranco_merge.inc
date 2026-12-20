LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE hammad_taranco_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE hammad_taranco_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE hammad_taranco_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2734,713);
CREATE TEMP TABLE hammad_taranco_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2734);
CREATE TEMP TABLE hammad_taranco_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE hammad_taranco_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2734,713) AND authors='Pierre HAMMAD; Armand TARANCO' AND publisher='Cujas'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='exercicesdeprobabilités'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=713 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2734) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (713,2734))<>4
 OR (SELECT count(*) FROM book_author WHERE book_id IN (713,2734) AND ((author_id=445 AND position=1) OR (author_id=926 AND position=2)))<>4
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2734,713))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2734,713))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2734,713))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=713 AND location_id=1 AND copies=2)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2734,713) OR prerequisite_id IN (2734,713))
 THEN RAISE EXCEPTION 'Unexpected Hammad–Taranco group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,713,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Both sources name the same Cujas exercise book. Jury reports corroborate the title and authors, but the printed identifier is invalid.'
 FROM book_record r WHERE book_id IN (2734);
 UPDATE hammad_taranco_sources SET book_id=713 WHERE book_id IN (2734);
 UPDATE book_source SET book_id=713 WHERE book_id IN (2734);
 UPDATE book_record SET notes=concat_ws(E'\n',notes,'Duplicate 2734 merged. The Cujas title is corroborated by the 2006 and 2018 jury lists; no verified year or ISBN. A malformed number in the later report is not promoted to ISBN.') WHERE book_id=713;
 DELETE FROM book_record WHERE book_id IN (2734);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE hammad_taranco_sources) UNION ALL (TABLE hammad_taranco_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE hammad_taranco_holdings) UNION ALL (TABLE hammad_taranco_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE hammad_taranco_deps) UNION ALL (TABLE hammad_taranco_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE hammad_taranco_imports) UNION ALL (TABLE hammad_taranco_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE hammad_taranco_authors) UNION ALL (TABLE hammad_taranco_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>713 EXCEPT ALL TABLE hammad_taranco_books)
     UNION ALL (TABLE hammad_taranco_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>713))
 THEN RAISE EXCEPTION 'Hammad–Taranco merge changed protected records'; END IF;
END $$;









