LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE genet_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE genet_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE genet_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2703,679);
CREATE TEMP TABLE genet_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2703);
CREATE TEMP TABLE genet_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE genet_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2703,679) AND authors='Jean GENET' AND publisher='Vuibert'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='mesureetintégrationthéorieélémentairecoursetexercicesrésolus'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=679 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2703) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (679,2703))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (679,2703) AND author_id=386 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2703,679))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2703,679))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2703,679))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=679 AND location_id=1 AND copies=2)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2703,679) OR prerequisite_id IN (2703,679))
 THEN RAISE EXCEPTION 'Unexpected Genet group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,679,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Vuibert edition, 1976, according to university library catalogues; confirmed by the digitized Vuibert book; distinct from the multiple-author exercise collection.'
 FROM book_record r WHERE book_id IN (2703);
 UPDATE genet_sources SET book_id=679 WHERE book_id IN (2703);
 UPDATE book_source SET book_id=679 WHERE book_id IN (2703);
 UPDATE book_record SET publication_year=1976,isbn='9782711722044',notes=concat_ws(E'\n',notes,'Duplicate 2703 merged. University library catalogues identify the Vuibert print edition as 1976. The digitized Vuibert book catalogue gives ISBN 9782711722044.') WHERE book_id=679;
 DELETE FROM book_record WHERE book_id IN (2703);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE genet_sources) UNION ALL (TABLE genet_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE genet_holdings) UNION ALL (TABLE genet_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE genet_deps) UNION ALL (TABLE genet_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE genet_imports) UNION ALL (TABLE genet_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE genet_authors) UNION ALL (TABLE genet_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>679 EXCEPT ALL TABLE genet_books)
     UNION ALL (TABLE genet_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>679))
 THEN RAISE EXCEPTION 'Genet merge changed protected records'; END IF;
END $$;







