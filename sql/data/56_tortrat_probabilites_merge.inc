LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE tortrat_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE tortrat_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE tortrat_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2906,928);
CREATE TEMP TABLE tortrat_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2906);
CREATE TEMP TABLE tortrat_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE tortrat_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2906,928) AND authors='Albert TORTRAT' AND publisher='Masson'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='calculdesprobabilitésetintroductionauxprocessusaléatoires'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=928 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2906) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (928,2906))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (928,2906) AND author_id=945 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2906,928))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2906,928))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2906,928))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=928 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2906,928) OR prerequisite_id IN (2906,928))
 THEN RAISE EXCEPTION 'Unexpected Tortrat group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,928,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Masson edition, 1971, according to university library catalogues; confirmed by the Guelma university catalogue.'
 FROM book_record r WHERE book_id IN (2906);
 UPDATE tortrat_sources SET book_id=928 WHERE book_id IN (2906);
 UPDATE book_source SET book_id=928 WHERE book_id IN (2906);
 UPDATE book_record SET publication_year=1971,notes=concat_ws(E'\n',notes,'Duplicate 2906 merged. University library catalogues identify the Masson print edition as 1971. No ISBN assigned.') WHERE book_id=928;
 DELETE FROM book_record WHERE book_id IN (2906);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE tortrat_sources) UNION ALL (TABLE tortrat_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE tortrat_holdings) UNION ALL (TABLE tortrat_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE tortrat_deps) UNION ALL (TABLE tortrat_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE tortrat_imports) UNION ALL (TABLE tortrat_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE tortrat_authors) UNION ALL (TABLE tortrat_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>928 EXCEPT ALL TABLE tortrat_books)
     UNION ALL (TABLE tortrat_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>928))
 THEN RAISE EXCEPTION 'Tortrat merge changed protected records'; END IF;
END $$;






