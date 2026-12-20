LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE caldero_expected_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE caldero_other_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (1002,1102);
CREATE TEMP TABLE caldero_other_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id<>1002;
CREATE TEMP TABLE caldero_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE caldero_dependencies ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE caldero_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM book WHERE book_id=1002 AND isbn='2916352619'
                AND publication_year=2017 AND title LIKE 'Nouvelles histoires hédonistes%Tome 1'
                AND authors='Philippe CALDERO; Jérôme GERMONI' AND publisher='Éditions Calvage & Mounet')
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=1102 AND isbn='9782916352619'
                AND publication_year=2017 AND edition_label='2e édition (2017)'
                AND title LIKE 'Nouvelles histoires hédonistes%Tome 1'
                AND authors='Philippe CALDERO; Jérôme GERMONI' AND publisher='Calvage & Mounet')
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1002)
    IS DISTINCT FROM (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1102)
 OR (SELECT count(*) FROM book_source WHERE book_id=1002)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=1102)<>2
 OR EXISTS (SELECT 1 FROM book_source a JOIN book_source b USING(import_row_id) WHERE a.book_id=1002 AND b.book_id=1102)
 OR EXISTS (SELECT 1 FROM book_availability WHERE book_id IN (1002,1102))
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (1002,1102) OR prerequisite_id IN (1002,1102))
 THEN RAISE EXCEPTION 'Unexpected Caldero–Germoni edition, sources, holdings, or dependency state'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT 1002,1102,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=1002),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=1002),
        'Calvage & Mounet, 2017, second print edition, tome 1: ISBN-10 2916352619 equals ISBN-13 9782916352619.'
 FROM book_record r WHERE book_id=1002;
 UPDATE caldero_expected_sources SET book_id=1102 WHERE book_id=1002;
 UPDATE book_source SET book_id=1102 WHERE book_id=1002;
 UPDATE book_record SET notes=concat_ws(E'\n',notes,'Print duplicate 1002 merged: equivalent ISBN 2916352619 / 9782916352619, second edition, tome 1.') WHERE book_id=1102;
 DELETE FROM book_record WHERE book_id=1002;

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE caldero_expected_sources)
            UNION ALL (TABLE caldero_expected_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE caldero_holdings)
            UNION ALL (TABLE caldero_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE caldero_dependencies)
            UNION ALL (TABLE caldero_dependencies EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE caldero_imports)
            UNION ALL (TABLE caldero_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE caldero_other_authors)
            UNION ALL (TABLE caldero_other_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>1102 EXCEPT ALL TABLE caldero_other_books)
            UNION ALL (TABLE caldero_other_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>1102))
 THEN RAISE EXCEPTION 'Merge changed protected records or lost a citation'; END IF;
END $$;
