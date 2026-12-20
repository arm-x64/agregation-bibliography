LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row, editorial_book_merge_archive IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE el_amrani_expected_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE el_amrani_other_books ON COMMIT DROP AS SELECT * FROM book_record WHERE book_id NOT IN (998,2995);
CREATE TEMP TABLE el_amrani_other_authors ON COMMIT DROP AS SELECT * FROM book_author WHERE book_id<>998;
CREATE TEMP TABLE el_amrani_holdings ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE el_amrani_dependencies ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE el_amrani_imports ON COMMIT DROP AS TABLE import_row;

DO $$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM book WHERE book_id=998 AND isbn='2729839038'
                AND publication_year=2008 AND edition_label IS NULL AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='analysedefourierdanslesespacesfonctionnelsniveaum1'
                AND authors='Mohammed EL AMRANI' AND publisher='Éditions Ellipses')
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=2995 AND isbn IS NULL
                AND publication_year=2008 AND edition_label IS NULL
                AND regexp_replace(lower(title),'[^[:alnum:]]','','g')='analysedefourierdanslesespacesfonctionnelsniveaum1'
                AND authors='Mohammed EL AMRANI' AND publisher='Ellipses')
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=998)
    IS DISTINCT FROM (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=2995)
 OR (SELECT count(*) FROM book_source WHERE book_id=998)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=2995)<>2
 OR EXISTS (SELECT 1 FROM book_source a JOIN book_source b USING(import_row_id) WHERE a.book_id=998 AND b.book_id=2995)
 OR (SELECT count(*) FROM book_source s JOIN import_row r USING(import_row_id)
     WHERE s.book_id=2995 AND r.raw_data->>'year'='2008' AND r.raw_data->>'publisher'='Ellipses')<>1
 OR EXISTS (SELECT 1 FROM book_availability WHERE book_id IN (998,2995))
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (998,2995) OR prerequisite_id IN (998,2995))
 THEN RAISE EXCEPTION 'Unexpected El Amrani edition, sources, holdings, or dependency state'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT 998,2995,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=998),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=998),
        'Ellipses, Analyse de Fourier dans les espaces fonctionnels, niveau M1, 2008. Publisher confirms ISBN 2729839038; the other record had no ISBN.'
 FROM book_record r WHERE book_id=998;
 UPDATE el_amrani_expected_sources SET book_id=2995 WHERE book_id=998;
 UPDATE book_source SET book_id=2995 WHERE book_id=998;
 DELETE FROM book_record WHERE book_id=998;
 UPDATE book_record SET isbn='9782729839031',
   notes=concat_ws(E'\n',notes,'Duplicate 998 merged: Ellipses confirms ISBN 978-2-7298-3903-1 for the 2008 print book.') WHERE book_id=2995;

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE el_amrani_expected_sources)
            UNION ALL (TABLE el_amrani_expected_sources EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE el_amrani_holdings)
            UNION ALL (TABLE el_amrani_holdings EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE el_amrani_dependencies)
            UNION ALL (TABLE el_amrani_dependencies EXCEPT ALL TABLE dependency))
 OR EXISTS ((TABLE import_row EXCEPT ALL TABLE el_amrani_imports)
            UNION ALL (TABLE el_amrani_imports EXCEPT ALL TABLE import_row))
 OR EXISTS ((TABLE book_author EXCEPT ALL TABLE el_amrani_other_authors)
            UNION ALL (TABLE el_amrani_other_authors EXCEPT ALL TABLE book_author))
 OR EXISTS ((SELECT * FROM book_record WHERE book_id<>2995 EXCEPT ALL TABLE el_amrani_other_books)
            UNION ALL (TABLE el_amrani_other_books EXCEPT ALL SELECT * FROM book_record WHERE book_id<>2995))
 THEN RAISE EXCEPTION 'Merge changed protected records or lost a citation'; END IF;
END $$;


