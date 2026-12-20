LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE el_kacimi_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE el_kacimi_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE el_kacimi_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2671,634);
CREATE TEMP TABLE el_kacimi_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2671);
CREATE TEMP TABLE el_kacimi_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE el_kacimi_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2671,634) AND authors='Aziz EL KACIMI ALAOUI; Hervé QUEFFÉLEC; Carlos SACRÉ; Valerio VASSALLO' AND publisher='Ellipses'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='quelquesaspectsdesmathématiquesactuelles'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=634 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2671) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (634,2671))<>8
 OR (SELECT count(*) FROM book_author WHERE book_id IN (634,2671) AND ((author_id=322 AND position=1) OR (author_id=763 AND position=2) OR (author_id=836 AND position=3) OR (author_id=961 AND position=4)))<>8
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2671,634))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2671,634))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2671,634))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=634 AND location_id=1 AND copies=3)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2671,634) OR prerequisite_id IN (2671,634))
 THEN RAISE EXCEPTION 'Unexpected El Kacimi et al. group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,634,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Ellipses edition, 1998, according to university library catalogues; confirmed by Publimath.'
 FROM book_record r WHERE book_id IN (2671);
 UPDATE el_kacimi_sources SET book_id=634 WHERE book_id IN (2671);
 UPDATE book_source SET book_id=634 WHERE book_id IN (2671);
 UPDATE book_record SET publication_year=1998,isbn='9782729868352',notes=concat_ws(E'\n',notes,'Duplicate 2671 merged. University library catalogues identify the Ellipses print edition as 1998. Publimath confirms ISBN 9782729868352.') WHERE book_id=634;
 DELETE FROM book_record WHERE book_id IN (2671);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE el_kacimi_sources) UNION ALL (TABLE el_kacimi_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE el_kacimi_holdings) UNION ALL (TABLE el_kacimi_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE el_kacimi_deps) UNION ALL (TABLE el_kacimi_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE el_kacimi_imports) UNION ALL (TABLE el_kacimi_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE el_kacimi_authors) UNION ALL (TABLE el_kacimi_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>634 EXCEPT ALL TABLE el_kacimi_books)
     UNION ALL (TABLE el_kacimi_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>634))
 THEN RAISE EXCEPTION 'El Kacimi et al. merge changed protected records'; END IF;
END $$;








