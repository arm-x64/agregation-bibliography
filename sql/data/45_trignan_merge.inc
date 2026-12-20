LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE trignan_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE trignan_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE trignan_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2907,930);
CREATE TEMP TABLE trignan_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2907);
CREATE TEMP TABLE trignan_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE trignan_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2907,930) AND authors='Jean TRIGNAN' AND publisher='Vuibert'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='constructionsgéométriquesetcourbesremarquables'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=930 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2907) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (930,2907))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (930,2907) AND author_id=949 AND position=1)<>2
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2907,930))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2907,930))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2907,930))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=930 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2907,930) OR prerequisite_id IN (2907,930))
 THEN RAISE EXCEPTION 'Unexpected Trignan group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,930,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Vuibert edition, 2004, according to university library catalogues; confirmed by Publimath and the university catalogue; exact title is already cited in a 2006 jury report.'
 FROM book_record r WHERE book_id IN (2907);
 UPDATE trignan_sources SET book_id=930 WHERE book_id IN (2907);
 UPDATE book_source SET book_id=930 WHERE book_id IN (2907);
 UPDATE book_record SET publication_year=2004,isbn='9782711771240',notes=concat_ws(E'\n',notes,'Duplicate 2907 merged. University library catalogues identify the Vuibert print edition as 2004. Publimath confirms ISBN 9782711771240.') WHERE book_id=930;
 DELETE FROM book_record WHERE book_id IN (2907);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE trignan_sources) UNION ALL (TABLE trignan_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE trignan_holdings) UNION ALL (TABLE trignan_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE trignan_deps) UNION ALL (TABLE trignan_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE trignan_imports) UNION ALL (TABLE trignan_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE trignan_authors) UNION ALL (TABLE trignan_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>930 EXCEPT ALL TABLE trignan_books)
     UNION ALL (TABLE trignan_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>930))
 THEN RAISE EXCEPTION 'Trignan merge changed protected records'; END IF;
END $$;






