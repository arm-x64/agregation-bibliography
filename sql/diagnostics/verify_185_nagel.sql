DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2335 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2834))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2834) AND survivor_book_id=826)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=826 AND publication_year=1989 AND authors='Ernest NAGEL; James R. NEWMAN; Kurt GÖDEL; Jean-Yves GIRARD' AND publisher='Seuil' AND isbn IS NULL AND edition_label='Grand format')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id DESC) FROM book_source WHERE book_id=826)
 IS DISTINCT FROM ARRAY['fcfb319a-a270-446d-82d4-5f92bc9c74da','5f459820-cb04-413c-83e9-0c286b939c5c']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=826 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Nagel et al. mismatch'; END IF;
END $$;
