LOCK TABLE book_record, book_author, book_source, book_availability, dependency, import_row IN SHARE ROW EXCLUSIVE MODE;
CREATE TABLE IF NOT EXISTS editorial_book_merge_archive (
    retired_book_id bigint PRIMARY KEY,
    survivor_book_id bigint NOT NULL,
    original_book jsonb NOT NULL,
    author_links jsonb NOT NULL,
    source_links jsonb NOT NULL,
    decision text NOT NULL
);
CREATE TEMP TABLE zuily_links_expected ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE zuily_holdings_before ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE zuily_dependencies_before ON COMMIT DROP AS TABLE dependency;
CREATE TEMP TABLE zuily_ebook_before ON COMMIT DROP AS
 SELECT * FROM book_record WHERE regexp_replace(coalesce(isbn,''),'[^0-9X]','','g')='9782100817085';
DO $$
BEGIN
 IF NOT EXISTS (SELECT 1 FROM book WHERE book_id=1027 AND isbn='2100811800'
      AND authors='Claude ZUILY; Hervé QUEFFÉLEC' AND publisher='Éditions Dunod'
      AND publication_year=2020 AND edition_label='5e édition' AND volume IS NULL)
 OR NOT EXISTS (SELECT 1 FROM book WHERE book_id=1089 AND isbn='9782100811809'
      AND authors='Claude ZUILY; Hervé QUEFFÉLEC' AND publisher='Dunod'
      AND publication_year=2020 AND edition_label='5e édition' AND volume IS NULL)
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1027)
    IS DISTINCT FROM (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1089)
 OR (SELECT count(*) FROM book_source WHERE book_id=1027)<>1
 OR (SELECT count(*) FROM book_source WHERE book_id=1089)<>10
 OR EXISTS (SELECT 1 FROM book_source a JOIN book_source b USING(import_row_id) WHERE a.book_id=1027 AND b.book_id=1089)
 OR EXISTS (SELECT 1 FROM book_availability WHERE book_id=1027)
 OR (SELECT count(*) FROM book_availability WHERE book_id=1089)<>1
 OR NOT EXISTS (SELECT 1 FROM book_availability WHERE book_id=1089 AND location_id=1 AND copies=5)
 OR EXISTS (SELECT 1 FROM dependency WHERE book_id IN (1027,1089) OR prerequisite_id IN (1027,1089))
 THEN RAISE EXCEPTION 'The exact print pair or its source, holdings, or dependency state differs'; END IF;

 INSERT INTO editorial_book_merge_archive
 SELECT 1027,1089,to_jsonb(r),
        (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=1027),
        (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=1027),
        'Dunod 2020, fifth print edition: ISBN-10 2100811800 equals ISBN-13 9782100811809. Ebook excluded.'
 FROM book_record r WHERE book_id=1027;
 UPDATE book_source SET book_id=1089 WHERE book_id=1027;
 UPDATE zuily_links_expected SET book_id=1089 WHERE book_id=1027;
 UPDATE book_record SET notes=concat_ws(E'\n',notes,'Print duplicate 1027 merged: ISBN-10 2100811800 equals print ISBN-13 9782100811809 (Dunod, 2020, 5e édition). Ebook excluded.') WHERE book_id=1089;
 DELETE FROM book_record WHERE book_id=1027;

 IF EXISTS ((TABLE book_source EXCEPT ALL TABLE zuily_links_expected)
            UNION ALL (TABLE zuily_links_expected EXCEPT ALL TABLE book_source))
 OR EXISTS ((TABLE book_availability EXCEPT ALL TABLE zuily_holdings_before)
            UNION ALL (TABLE zuily_holdings_before EXCEPT ALL TABLE book_availability))
 OR EXISTS ((TABLE dependency EXCEPT ALL TABLE zuily_dependencies_before)
            UNION ALL (TABLE zuily_dependencies_before EXCEPT ALL TABLE dependency))
 OR EXISTS ((SELECT * FROM book_record WHERE regexp_replace(coalesce(isbn,''),'[^0-9X]','','g')='9782100817085'
            EXCEPT ALL TABLE zuily_ebook_before)
            UNION ALL (TABLE zuily_ebook_before EXCEPT ALL
            SELECT * FROM book_record WHERE regexp_replace(coalesce(isbn,''),'[^0-9X]','','g')='9782100817085'))
 OR (SELECT count(*) FROM book_source WHERE book_id=1089)<>11
 THEN RAISE EXCEPTION 'Merge changed a protected record or failed to preserve all source links'; END IF;
END $$;
