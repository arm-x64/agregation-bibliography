LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE bilineaire_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE bilineaire_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE bilineaire_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2552,468);
CREATE TEMP TABLE bilineaire_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id NOT IN (2552);
CREATE TEMP TABLE bilineaire_deps ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE bilineaire_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF (SELECT count(*) FROM book WHERE book_id IN (2552,468) AND authors='Jean-Marie ARNAUDIÈS; Pierre DELEZOIDE; Henri FRAYSSE' AND publisher='Dunod'
      AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='exercicesrésolusdalgèbrebilinéaireetgéométrieducoursdemathématiquestome4'
      AND volume IS NULL AND edition_label IS NULL
      AND ((book_id=468 AND isbn IS NULL AND publication_year IS NULL)
           OR (book_id IN (2552) AND isbn IS NULL AND publication_year IS NULL)))<>2
 OR (SELECT count(*) FROM book_author WHERE book_id IN (468,2552))<>6
 OR (SELECT count(*) FROM book_author WHERE book_id IN (468,2552) AND ((author_id=32 AND position=1) OR (author_id=268 AND position=2) OR (author_id=362 AND position=3)))<>6
 OR (SELECT count(*) FROM book_source WHERE book_id IN (2552,468))<>2
 OR (SELECT count(DISTINCT import_row_id) FROM book_source WHERE book_id IN (2552,468))<>2
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2552,468))<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=468 AND location_id=1 AND copies=1)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2552,468) OR prerequisite_id IN (2552,468))
 THEN RAISE EXCEPTION 'Unexpected Arnaudiès group or associated records'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,468,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
        'Printed Dunod edition, 1996, according to university library catalogues; the two source records both specify tome 4.'
 FROM book_record r WHERE book_id IN (2552);
 UPDATE bilineaire_sources SET book_id=468 WHERE book_id IN (2552);
 UPDATE book_source SET book_id=468 WHERE book_id IN (2552);
 UPDATE book_record SET publication_year=1996,notes=concat_ws(E'\n',notes,'Duplicate 2552 merged. University library catalogues identify the Dunod print edition as 1996. No ISBN assigned.') WHERE book_id=468;
 DELETE FROM book_record WHERE book_id IN (2552);

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE bilineaire_sources) UNION ALL (TABLE bilineaire_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE bilineaire_holdings) UNION ALL (TABLE bilineaire_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE bilineaire_deps) UNION ALL (TABLE bilineaire_deps EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE bilineaire_imports) UNION ALL (TABLE bilineaire_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE bilineaire_authors) UNION ALL (TABLE bilineaire_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>468 EXCEPT ALL TABLE bilineaire_books)
     UNION ALL (TABLE bilineaire_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>468))
 THEN RAISE EXCEPTION 'Arnaudiès merge changed protected records'; END IF;
END $$;





