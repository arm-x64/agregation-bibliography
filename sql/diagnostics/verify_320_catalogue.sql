-- Fail even on a step-319 catalogue with identical counts.
BEGIN READ ONLY;
DO $$
BEGIN
 IF current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM book_record) <> 2310
 OR (SELECT count(*) FROM book) <> 2310
 OR (SELECT count(*) FROM import_row) <> 3082
 OR (SELECT count(*) FROM book_source) <> 3211
 OR (SELECT count(*) FROM book_availability) <> 564
 OR (SELECT sum(copies) FROM book_availability) IS DISTINCT FROM 1236
 OR (SELECT count(*) FROM authors) <> 1203
 OR (SELECT count(*) FROM book_author) <> 3865
 OR EXISTS (TABLE dependency)
 THEN RAISE EXCEPTION 'Unexpected PostgreSQL version or catalogue totals at step 320'; END IF;

 IF EXISTS (
    SELECT * FROM (VALUES
      (545, NULL::int, '9782493230119', 'Calvage & Mounet'),
      (551, 1976, NULL, 'Armand Colin'),
      (576, 2020, '9782916352886', 'Calvage & Mounet'),
      (580, 1973, '9782225358937', 'Masson'),
      (584, 2002, '9782091790886', 'Nathan'),
      (675, 2017, '9782955958308', 'Olivier Garet')
    ) AS expected(id, year, isbn, publisher)
    EXCEPT SELECT book_id, publication_year, isbn, publisher FROM book
 ) THEN RAISE EXCEPTION 'Missing or incorrect step-320 metadata'; END IF;
END $$;
COMMIT;
