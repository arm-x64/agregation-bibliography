LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE problemes_geo_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE problemes_geo_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE problemes_geo_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2585,511);
CREATE TEMP TABLE problemes_geo_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2585);
CREATE TEMP TABLE problemes_geo_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE problemes_geo_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2585,511) AND authors='Marcel BERGER; Jean-Pic BERRY; Pierre PANSU; Xavier SAINT-RAYMOND' AND publisher='Cédic/Nathan'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='problèmesdegéométriecommentésetrédigés'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=511 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2585) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (511,2585))<>8
 OR (SELECT count(*) FROM book_author WHERE book_id IN (511,2585) AND ((author_id=93 AND position=1) OR (author_id=99 AND position=2) OR (author_id=715 AND position=3) OR (author_id=843 AND position=4)))<>8
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2585,511))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2585,511))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2585,511))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=511 AND location_id=1 AND copies=3)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2585,511) OR prerequisite_id IN (2585,511))
 THEN RAISE EXCEPTION 'Unexpected Berger group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,511,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Cédic/Nathan edition, 1982, according to university library catalogues; the BnF identifies it as volume 6 of Géométrie.'
 FROM book_record r WHERE book_id IN (2585);
 UPDATE problemes_geo_sources SET book_id=511 WHERE book_id IN (2585);
 UPDATE book_source SET book_id=511 WHERE book_id IN (2585);
 UPDATE book_record SET publication_year=1982,notes=concat_ws(E'\n',notes,'Duplicate 2585 merged. University library catalogues identify the Cédic/Nathan print edition as 1982. The BnF credits Marcel Berger with the collaboration of Jean-Pic Berry, Pierre Pansu and Xavier Saint-Raymond. Existing person links and source text are retained.') WHERE book_id=511;
 DELETE FROM book_record WHERE book_id IN (2585);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE problemes_geo_sources) UNION ALL (TABLE problemes_geo_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE problemes_geo_holdings) UNION ALL (TABLE problemes_geo_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE problemes_geo_deps) UNION ALL (TABLE problemes_geo_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE problemes_geo_imports) UNION ALL (TABLE problemes_geo_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE problemes_geo_authors) UNION ALL (TABLE problemes_geo_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>511 EXCEPT ALL TABLE problemes_geo_books)
     UNION ALL (TABLE problemes_geo_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>511))
 THEN RAISE EXCEPTION 'Berger merge changed protected records'; END IF;
END $$;





