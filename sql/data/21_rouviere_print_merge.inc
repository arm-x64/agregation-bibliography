LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE rouviere_expected_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE rouviere_other_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (1023,1104);
CREATE TEMP TABLE rouviere_other_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id<>1023;
CREATE TEMP TABLE rouviere_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE rouviere_dependencies ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE rouviere_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM book WHERE book_id=1023 AND isbn='2842251865'
                AND publication_year=2015 AND edition_label='4e édition' AND title LIKE 'Petit guide de calcul différentiel%'
                AND authors='François ROUVIÈRE' AND publisher='Éditions Cassini')
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=1104 AND isbn='9782842251864'
                AND publication_year=2014 AND edition_label='4e édition revue et corrigée'
                AND title LIKE 'Petit guide du calcul différentiel%'
                AND authors='François ROUVIÈRE' AND publisher='Cassini')
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1023)
    IS DISTINCT FROM (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1104)
 OR (SELECT count(*) FROM book_source WHERE book_id=1023)<>7
 OR (SELECT count(*) FROM book_source WHERE book_id=1104)<>1
 OR EXISTS (SELECT 1 FROM book_source a JOIN book_source b USING(import_row_id) WHERE a.book_id=1023 AND b.book_id=1104)
 OR EXISTS (SELECT 1 FROM book_availability WHERE book_id=1104)
 OR (SELECT count(*) FROM book_availability WHERE book_id=1023)<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=1023 AND location_id=1 AND copies=4)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (1023,1104) OR prerequisite_id IN (1023,1104))
 THEN RAISE EXCEPTION 'Unexpected Rouvière edition, sources, holdings, or dependency state'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT 1023,1104,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=1023),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=1023),
        'Same Cassini fourth print edition: ISBN-10 2842251865 equals ISBN-13 9782842251864. Cassini gives 2015; former survivor year 2014 retained in notes.'
 FROM book_record r WHERE book_id=1023;
 UPDATE rouviere_expected_sources SET book_id=1104 WHERE book_id=1023;
 UPDATE book_source SET book_id=1104 WHERE book_id=1023;
 UPDATE rouviere_holdings SET book_id=1104 WHERE book_id=1023;
 UPDATE book_availability SET book_id=1104 WHERE book_id=1023;
 UPDATE book_record AS survivor SET title=retired.title, publication_year=2015,
   notes=concat_ws(E'\n',survivor.notes,retired.notes,
     'Print duplicate 1023 merged. Cassini dates the fourth edition (ISBN 9782842251864) to 2015; this record formerly used 2014. Both original citations and their source metadata are retained.',
     'Former catalogue title: ' || survivor.title)
 FROM book_record AS retired WHERE survivor.book_id=1104 AND retired.book_id=1023;
 DELETE FROM book_record WHERE book_id=1023;

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE rouviere_expected_sources)
            UNION ALL (TABLE rouviere_expected_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE rouviere_holdings)
            UNION ALL (TABLE rouviere_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE rouviere_dependencies)
            UNION ALL (TABLE rouviere_dependencies EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE rouviere_imports)
            UNION ALL (TABLE rouviere_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE rouviere_other_authors)
            UNION ALL (TABLE rouviere_other_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>1104 EXCEPT ALL TABLE rouviere_other_books)
            UNION ALL (TABLE rouviere_other_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>1104))
 THEN RAISE EXCEPTION 'Merge changed protected records or lost a citation'; END IF;
END $$;
