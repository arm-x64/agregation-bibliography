LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE saux_picart_expected_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE saux_picart_other_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (2879,1373);
CREATE TEMP TABLE saux_picart_other_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id<>2879;
CREATE TEMP TABLE saux_picart_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE saux_picart_dependencies ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE saux_picart_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM book WHERE book_id=2879 AND isbn IS NULL
                AND publication_year IS NULL AND edition_label IS NULL AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='coursdecalculformelalgorithmesfondamentaux'
                AND authors='Philippe SAUX PICART' AND publisher='Ellipses')
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=1373 AND isbn='9782729899752'
                AND publication_year=1999 AND edition_label IS NULL
                AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='coursdecalculformelalgorithmesfondamentaux'
                AND authors='Philippe SAUX PICART' AND publisher='Ellipses')
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=2879)
    IS DISTINCT FROM (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1373)
 OR (SELECT count(*) FROM book_source WHERE book_id=2879)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=1373)<>2
 OR EXISTS (SELECT 1 FROM book_source a JOIN book_source b USING(import_row_id) WHERE a.book_id=2879 AND b.book_id=1373)
 OR (SELECT count(*) FROM book_source s JOIN import_row r USING(import_row_id)
     WHERE s.book_id=2879 AND r.raw_data->>'author'='SAUX-PICART P.' AND r.raw_data->>'publisher'='Ellipses')<>1
 OR EXISTS (SELECT 1 FROM book_availability WHERE book_id IN (2879,1373))
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (2879,1373) OR prerequisite_id IN (2879,1373))
 THEN RAISE EXCEPTION 'Unexpected Saux Picart edition, sources, holdings, or dependency state'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT 2879,1373,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=2879),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=2879),
        'Exact title, author and publisher match; source 2879 is undated. Ellipses confirms the 1999 book ISBN 9782729899752.'
 FROM book_record r WHERE book_id=2879;
 UPDATE saux_picart_expected_sources SET book_id=1373 WHERE book_id=2879;
 UPDATE book_source SET book_id=1373 WHERE book_id=2879;
 DELETE FROM book_record WHERE book_id=2879;
 UPDATE book_record SET notes=concat_ws(E'\n',notes,'Duplicate 2879 merged on matching title, author and publisher; the original undated citation is preserved.') WHERE book_id=1373;

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE saux_picart_expected_sources)
            UNION ALL (TABLE saux_picart_expected_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE saux_picart_holdings)
            UNION ALL (TABLE saux_picart_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE saux_picart_dependencies)
            UNION ALL (TABLE saux_picart_dependencies EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE saux_picart_imports)
            UNION ALL (TABLE saux_picart_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE saux_picart_other_authors)
            UNION ALL (TABLE saux_picart_other_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>1373 EXCEPT ALL TABLE saux_picart_other_books)
            UNION ALL (TABLE saux_picart_other_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>1373))
 THEN RAISE EXCEPTION 'Merge changed protected records or lost a citation'; END IF;
END $$;



