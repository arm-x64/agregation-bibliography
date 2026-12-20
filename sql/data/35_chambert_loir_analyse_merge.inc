LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE analyse1_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE analyse1_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE analyse1_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2616,569);
CREATE TEMP TABLE analyse1_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2616);
CREATE TEMP TABLE analyse1_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE analyse1_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2616,569) AND authors='Antoine CHAMBERT-LOIR; Stéfane FERMIGIER; Vincent MAILLOT' AND publisher='Masson'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='exercicesdemathématiquespourlagrégationanalyse1secondeéditionrevueetcorrigée'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=569 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2616) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (569,2616))<>6
 OR (SELECT count(*) FROM book_author WHERE book_id IN (569,2616) AND ((author_id=177 AND position=1) OR (author_id=341 AND position=2) OR (author_id=608 AND position=3)))<>6
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2616,569))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2616,569))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2616,569))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=569 AND location_id=1 AND copies=5)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2616,569) OR prerequisite_id IN (2616,569))
 THEN RAISE EXCEPTION 'Unexpected Chambert-Loir group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,569,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Both sources name Analyse 1, revised and corrected second edition. BnF confirms Masson 1997 and ISBN-10 2225855161.'
 FROM book_record r WHERE book_id IN (2616);
 UPDATE analyse1_sources SET book_id=569 WHERE book_id IN (2616);
 UPDATE book_source SET book_id=569 WHERE book_id IN (2616);
 UPDATE book_record SET publication_year=1997,edition_label='2e édition revue et corrigée',isbn='9782225855160',notes=concat_ws(E'\n',notes,'Duplicate 2616 merged: Analyse 1, revised and corrected second edition. BnF confirms Masson 1997 and ISBN-10 2225855161.') WHERE book_id=569;
 DELETE FROM book_record WHERE book_id IN (2616);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE analyse1_sources) UNION ALL (TABLE analyse1_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE analyse1_holdings) UNION ALL (TABLE analyse1_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE analyse1_deps) UNION ALL (TABLE analyse1_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE analyse1_imports) UNION ALL (TABLE analyse1_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE analyse1_authors) UNION ALL (TABLE analyse1_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>569 EXCEPT ALL TABLE analyse1_books)
     UNION ALL (TABLE analyse1_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>569))
 THEN RAISE EXCEPTION 'Berger merge changed protected records'; END IF;
END $$;






