-- ============================================================
-- data/06_resolve_missing_titles.sql
-- Resolves the two import rows still flagged "Missing title"
-- (sql/diagnostics/review_import_mismatches.sql). Details were supplied by
-- the catalog owner from the publishers' own pages.
--
-- 1. lauragaymath row 2, author "Al Fakir", subject "Algèbre": the title was
--    missing. Publisher page (Ellipses): "Algèbre et théorie des nombres -
--    Cryptographie - Primalité", Sabah Al Fakir, collection "Mathématiques à
--    l'université", published 15.04.2003, ISBN 9782729814809.
--    sql/diagnostics/review_al_fakir.sql found no existing book with this
--    ISBN, author or title, so a NEW book is created and linked to the row.
--
-- 2. newmegamaths rows 116-117: the source had one entry, "Formulaire de maths
--    : avec résumés de cours : Licence, prépas, CAPES" (row 116, already a
--    book) and the year "2022" spilled into the next line, which was imported
--    as row 117 (author "2022", no title). Publisher page (De Boeck
--    Supérieur): "Formulaire de maths - Avec résumés de cours - Licence •
--    Prépas • Capes", Olivier Rodot and Jean-Étienne Rombaldi, 1e édition,
--    août 2022, 448 pages. MégaMaths item 83 (p. 45) specifies no format.
--    When the Skyhost print record is present, retain that edition and
--    link both MégaMaths rows to it. Otherwise complete row 116 as before.
--    https://www.deboecksuperieur.com/livre/9782807339880-formulaire-de-maths
--    https://www.deboecksuperieur.com/numerique/9782807341425-formulaire-de-maths
--
-- ISBNs are stored as digits only, like the loader does. Both were checked:
-- ISBN-13 check digits are 9 (2729814809) and 5 (2807341425).
-- The original raw_data of the import rows is never changed.
--
-- psql defaults to a rehearsal (ROLLBACK). Pass -v apply=1 to commit.
-- Safe to re-run: aborts without changes if a row is already handled.
-- ============================================================
\set ON_ERROR_STOP on
\if :{?apply}
\else
  \set apply 0
\endif
BEGIN;
SET LOCAL lock_timeout = '5s';
LOCK TABLE book, book_source, import_row, import_batch IN SHARE ROW EXCLUSIVE MODE;

DO $$
DECLARE
    al_fakir_row uuid;
    matches bigint;
    rombaldi_row uuid;
    year_row uuid;
    formulaire_id bigint;
    print_id bigint;
    new_id bigint;
BEGIN
    -- ---- 1. Al Fakir: locate and check the source row -------------------
    SELECT c.import_row_id, count(*) OVER () INTO al_fakir_row, matches
    FROM import_book_candidate c JOIN import_row r USING (import_row_id)
    WHERE c.source_filename = 'sites.google.com__site__lauragaymath__agregation__bibliographie.csv'
      AND c.source_row_number = 2 AND c.author_raw = 'Al Fakir'
      AND c.title_raw IS NULL AND r.processing_status = 'REVIEW_REQUIRED'
      AND NOT EXISTS (SELECT FROM book_source s WHERE s.import_row_id = c.import_row_id);
    IF matches > 1 THEN
        RAISE EXCEPTION 'Ambiguous Al Fakir import batches';
    END IF;
    IF al_fakir_row IS NULL THEN
        RAISE EXCEPTION 'Laura Gay row 2 (Al Fakir) is missing or already handled. No changes made';
    END IF;
    IF EXISTS (SELECT FROM book
               WHERE regexp_replace(upper(isbn), '[^0-9X]', '', 'g') ~ '^(978)?272981480[0-9X]$'
                  OR authors ~* 'fak[iy]r') THEN
        RAISE EXCEPTION 'A book with this ISBN or author already exists. Review it instead. No changes made';
    END IF;

    INSERT INTO book (title, subtitle, authors, publisher, publication_year, isbn, subject, notes)
    VALUES ('Algèbre et théorie des nombres', 'Cryptographie - Primalité', 'Sabah Al Fakir',
            'Ellipses', 2003, '9782729814809', 'Algèbre',
            'Collection Mathématiques à l''université. Published 15.04.2003. '
            'Details from the Ellipses page; title missing in the Laura Gay list.')
    RETURNING book_id INTO new_id;

    INSERT INTO book_source (book_id, import_row_id) VALUES (new_id, al_fakir_row);

    UPDATE import_row
    SET processing_status = 'REVIEWED',
        processing_notes = concat_ws(E'\n', processing_notes,
            format('Title supplied from the Ellipses page (ISBN 9782729814809). Linked to new book %s.', new_id))
    WHERE import_row_id = al_fakir_row;

    -- ---- 2. Formulaire de maths: locate the rows and the existing book ---
    SELECT c.import_row_id, count(*) OVER () INTO year_row, matches
    FROM import_book_candidate c JOIN import_row r USING (import_row_id)
    WHERE c.source_filename = 'sites.google.com__view__newmegamaths__agregation.csv'
      AND c.source_row_number = 117 AND c.author_raw = '2022'
      AND c.title_raw IS NULL AND r.processing_status = 'REVIEW_REQUIRED'
      AND NOT EXISTS (SELECT FROM book_source s WHERE s.import_row_id = c.import_row_id);
    IF matches > 1 THEN
        RAISE EXCEPTION 'Ambiguous year import batches';
    END IF;
    IF year_row IS NULL THEN
        RAISE EXCEPTION 'newmegamaths row 117 ("2022") is missing or already handled. No changes made';
    END IF;

    SELECT c.import_row_id, b.book_id, count(*) OVER () INTO rombaldi_row, formulaire_id, matches
    FROM import_book_candidate c
    JOIN import_row original USING (import_row_id)
    JOIN import_row continuation ON continuation.import_row_id = year_row
        AND continuation.batch_id = original.batch_id
    JOIN book_source s ON s.import_row_id = c.import_row_id
    JOIN book b ON b.book_id = s.book_id
    WHERE c.source_filename = 'sites.google.com__view__newmegamaths__agregation.csv'
      AND c.source_row_number = 116 AND original.processing_status = 'IMPORTED'
      AND b.title = 'Formulaire de maths : avec résumés de cours : Licence, prépas, CAPES'
      AND b.authors = 'J.-E. Rombaldi; O. Rodot'
      AND b.subtitle IS NULL AND b.volume IS NULL AND b.publisher IS NULL
      AND b.edition_label IS NULL AND b.publication_year IS NULL AND b.isbn IS NULL
      AND b.notes IS NULL AND b.language IS NULL AND b.subject IS NULL;
    IF matches > 1 THEN
        RAISE EXCEPTION 'Ambiguous Formulaire book links';
    END IF;
    IF formulaire_id IS NULL THEN
        RAISE EXCEPTION 'The book of newmegamaths row 116 is missing or already completed. No changes made';
    END IF;
    -- Only the reviewed print edition may coexist with the incomplete
    -- citation. Resolve IDs through the original imports, not load order.
    SELECT b.book_id, count(*) OVER () INTO print_id, matches
    FROM book b JOIN book_source s USING (book_id)
    JOIN import_book_candidate c USING (import_row_id)
    WHERE c.source_filename = 'agreg.skyhost.eu__bibliographie.csv'
      AND c.source_row_number = 27 AND c.isbn_raw = '2807339883'
      AND b.title = 'Formulaire de maths Avec résumés de cours'
      AND b.authors = 'Olivier Rodot, Jean-Étienne Rombaldi'
      AND b.publisher = 'Éditions De Boeck Supérieur'
      AND b.publication_year = 2022 AND b.isbn = '2807339883'
      AND b.volume IS NULL AND b.edition_label IS NULL AND b.subtitle IS NULL;
    IF matches > 1 OR EXISTS (SELECT FROM book
               WHERE book_id <> formulaire_id AND book_id IS DISTINCT FROM print_id
                 AND (regexp_replace(upper(isbn), '[^0-9X]', '', 'g') ~ '^(978)?(280734142|280733988)[0-9X]$'
                      OR (title ~* 'formulaire de maths' AND authors ~* 'rombaldi|rodot'))) THEN
        RAISE EXCEPTION 'Another Formulaire de maths book or this ISBN already exists. Review the duplicate first. No changes made';
    END IF;

    IF print_id IS NOT NULL THEN
        IF EXISTS (SELECT FROM book_source
                   WHERE (book_id = formulaire_id AND import_row_id <> rombaldi_row)
                      OR (import_row_id = rombaldi_row AND book_id <> formulaire_id)) THEN
            RAISE EXCEPTION 'Unexpected links for the MégaMaths citation';
        END IF;
        UPDATE book_source SET book_id = print_id
        WHERE book_id = formulaire_id AND import_row_id = rombaldi_row;
        -- Foreign keys restrict deletion if there are holdings or dependencies.
        DELETE FROM book WHERE book_id = formulaire_id;
        UPDATE book SET notes = concat_ws(E'\n', notes,
            'Print ISBN-10: 2807339883. Digital ISBN-13: 9782807341425.',
            format('Merged duplicate book(s): %s.', formulaire_id))
        WHERE book_id = print_id;
        formulaire_id := print_id;
    END IF;

    UPDATE book
    SET title = 'Formulaire de maths',
        subtitle = 'Avec résumés de cours - Licence • Prépas • Capes',
        authors = 'Olivier Rodot; Jean-Étienne Rombaldi',
        publisher = 'De Boeck Supérieur',
        edition_label = '1e édition',
        publication_year = 2022,
        isbn = CASE WHEN print_id IS NULL THEN '9782807341425' ELSE '9782807339880' END,
        notes = concat_ws(E'\n', notes,
            '448 pages, August 2022. Details from the De Boeck Supérieur page. '
            'The source list had the year on a separate line (newmegamaths row 117).')
    WHERE book_id = formulaire_id;

    INSERT INTO book_source (book_id, import_row_id) VALUES (formulaire_id, year_row);

    UPDATE import_row
    SET processing_status = 'REVIEWED',
        processing_notes = concat_ws(E'\n', processing_notes,
            format('Not a book: the year of row 116 (Formulaire de maths) split onto its own line. Linked to book %s.', formulaire_id))
    WHERE import_row_id = year_row;
END $$;

-- Result: the two books, their source rows and remaining issues.
SELECT book_id, title, subtitle, authors, publisher, edition_label, publication_year, isbn, subject
FROM book
WHERE isbn IN ('9782729814809', '9782807341425', '9782807339880')
ORDER BY book_id;

SELECT c.source_filename, c.source_row_number, r.processing_status, s.book_id
FROM import_book_candidate c
JOIN import_row r USING (import_row_id)
LEFT JOIN book_source s USING (import_row_id)
WHERE (c.source_filename = 'sites.google.com__site__lauragaymath__agregation__bibliographie.csv'
       AND c.source_row_number = 2)
   OR (c.source_filename = 'sites.google.com__view__newmegamaths__agregation.csv'
       AND c.source_row_number IN (116, 117))
   OR (c.source_filename = 'agreg.skyhost.eu__bibliographie.csv'
       AND c.source_row_number = 27)
ORDER BY c.source_filename, c.source_row_number;

SELECT (SELECT count(*) FROM book) AS books,
       (SELECT count(*) FROM book_source) AS source_links,
       (SELECT count(*) FROM import_row WHERE processing_status = 'REVIEW_REQUIRED') AS unresolved;
\if :apply
    COMMIT;
\else
    ROLLBACK;
\endif
