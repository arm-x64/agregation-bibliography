LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE cogis_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE cogis_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE cogis_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2626,582);
CREATE TEMP TABLE cogis_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2626);
CREATE TEMP TABLE cogis_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE cogis_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2626,582) AND authors='Olivier COGIS; Claudine ROBERT' AND publisher='Vuibert'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='audelàdespontsdekönigsbergthéoriedesgraphesproblèmesthéoriealgorithmes'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=582 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2626) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (582,2626))<>4
 OR (SELECT count(*) FROM book_author WHERE book_id IN (582,2626) AND ((author_id=206 AND position=1) OR (author_id=800 AND position=2)))<>4
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2626,582))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2626,582))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2626,582))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=582 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2626,582) OR prerequisite_id IN (2626,582))
 THEN RAISE EXCEPTION 'Unexpected Cogis–Robert group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,582,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Vuibert edition, 2003, according to university library catalogues; ISBN 9782711753215 verified in Publimath.'
 FROM book_record r WHERE book_id IN (2626);
 UPDATE cogis_sources SET book_id=582 WHERE book_id IN (2626);
 UPDATE book_source SET book_id=582 WHERE book_id IN (2626);
 UPDATE book_record SET publication_year=2003,isbn='9782711753215',notes=concat_ws(E'\n',notes,'Duplicate 2626 merged. University library catalogues identify the Vuibert print edition as 2003. Publimath confirms ISBN 9782711753215.') WHERE book_id=582;
 DELETE FROM book_record WHERE book_id IN (2626);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE cogis_sources) UNION ALL (TABLE cogis_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE cogis_holdings) UNION ALL (TABLE cogis_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE cogis_deps) UNION ALL (TABLE cogis_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE cogis_imports) UNION ALL (TABLE cogis_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE cogis_authors) UNION ALL (TABLE cogis_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>582 EXCEPT ALL TABLE cogis_books)
     UNION ALL (TABLE cogis_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>582))
 THEN RAISE EXCEPTION 'Cogis–Robert merge changed protected records'; END IF;
END $$;





