LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE saks_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE saks_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE saks_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2874,899);
CREATE TEMP TABLE saks_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2874);
CREATE TEMP TABLE saks_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE saks_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2874,899) AND authors='Stanisław SAKS; Antoni ZYGMUND' AND publisher='Masson'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='fonctionsanalytiques'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=899 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2874) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (899,2874))<>4
 OR (SELECT count(*) FROM book_author WHERE book_id IN (899,2874) AND ((author_id=845 AND position=1) OR (author_id=1016 AND position=2)))<>4
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2874,899))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2874,899))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2874,899))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=899 AND location_id=1 AND copies=2)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2874,899) OR prerequisite_id IN (2874,899))
 THEN RAISE EXCEPTION 'Unexpected Saks–Zygmund group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,899,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Masson edition, 1970, according to university library catalogues; confirmed by Masson.'
 FROM book_record r WHERE book_id IN (2874);
 UPDATE saks_sources SET book_id=899 WHERE book_id IN (2874);
 UPDATE book_source SET book_id=899 WHERE book_id IN (2874);
 UPDATE book_record SET publication_year=1970,notes=concat_ws(E'\n',notes,'Duplicate 2874 merged. University library catalogues identify the Masson print edition as 1970. The university catalogue confirms ISBN 9782130392149.') WHERE book_id=899;
 DELETE FROM book_record WHERE book_id IN (2874);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE saks_sources) UNION ALL (TABLE saks_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE saks_holdings) UNION ALL (TABLE saks_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE saks_deps) UNION ALL (TABLE saks_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE saks_imports) UNION ALL (TABLE saks_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE saks_authors) UNION ALL (TABLE saks_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>899 EXCEPT ALL TABLE saks_books)
     UNION ALL (TABLE saks_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>899))
 THEN RAISE EXCEPTION 'Saks–Zygmund merge changed protected records'; END IF;
END $$;









