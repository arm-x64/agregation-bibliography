-- Include inside a transaction with one reviewed decision.
LOCK TABLE book_record, book_source, book_availability, book_author, authors, dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TABLE IF NOT EXISTS jury_fragment_archive(fragment bigint PRIMARY KEY, destination bigint NOT NULL, source_id uuid NOT NULL, original_book jsonb NOT NULL, original_availability jsonb NOT NULL);
CREATE TEMP TABLE inventory_before ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE links_before ON COMMIT DROP AS TABLE book_source;
DO $$
DECLARE d record; src uuid;
BEGIN
 SELECT * INTO STRICT d FROM decision;
 SELECT s.import_row_id INTO STRICT src FROM book_source s
 JOIN import_book_candidate c USING(import_row_id)
 JOIN book_record b USING(book_id)
 WHERE b.book_id=d.fragment AND b.title=d.spill AND b.unresolved_authors=d.credit
 AND c.source_filename='agreg.org__data__uploads__rapports__rapport_2026.csv'
 AND c.source_row_number=d.line;
 IF (SELECT count(*) FROM book_source WHERE book_id=d.fragment)<>1
 OR EXISTS(SELECT FROM book_author WHERE book_id=d.fragment)
 OR EXISTS(SELECT FROM dependency WHERE d.fragment IN (book_id,prerequisite_id))
 OR (SELECT count(*) FROM book_availability WHERE book_id=d.fragment)<>1
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=d.fragment AND location_id=1 AND copies IS NULL AND url IS NULL AND note IS NULL AND checked_on IS NULL)
 OR NOT EXISTS(SELECT FROM book_record b JOIN book_availability a USING(book_id)
 JOIN book_source s USING(book_id) JOIN import_book_candidate c USING(import_row_id)
 WHERE b.book_id=d.dest AND b.title=d.title AND a.location_id=1 AND a.copies=d.qty
 AND c.source_filename='agreg.org__data__uploads__rapports__rapport_2026.csv'
 AND c.source_row_number=d.neighbor)
 THEN RAISE EXCEPTION 'Source or holdings changed for %',d.fragment; END IF;
 UPDATE book_source SET book_id=d.dest WHERE book_id=d.fragment;
 UPDATE links_before SET book_id=d.dest WHERE book_id=d.fragment;
 IF d.fragment=530 THEN
   UPDATE book_record SET unresolved_authors=d.credit WHERE book_id=d.dest
   AND unresolved_authors='BROUZET J.C.; ELSNER B.; KACZMAREK L.';
   IF NOT FOUND THEN RAISE EXCEPTION 'Check L1 contributors'; END IF;
 END IF;
 INSERT INTO jury_fragment_archive SELECT d.fragment,d.dest,src,to_jsonb(b),to_jsonb(a) FROM book_record b JOIN book_availability a USING(book_id) WHERE b.book_id=d.fragment;
 DELETE FROM book_availability WHERE book_id=d.fragment;
 DELETE FROM inventory_before WHERE book_id=d.fragment;
 DELETE FROM book_record WHERE book_id=d.fragment;
 IF NOT FOUND THEN RAISE EXCEPTION 'Missing fragment'; END IF;
END $$;
