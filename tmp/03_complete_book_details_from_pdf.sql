-- ============================================================
-- data/03_complete_book_details_from_pdf.sql
-- Completes the 14 books created by 02_fix_flagged_import_rows.sql whose
-- author and/or publisher were missing from the OCR text. Values come from
-- the original library list: jury report 2026 (agreg.org), file
-- data/original/pdf/agreg.org_data_uploads_rapports_rapport_2026.pdf.
--
-- Each book is identified by its source row and title, and only if its note
-- still says "Check the PDF". The note is then replaced by the PDF page.
-- Evident typos are fixed (".J" -> "J.", "QUEFFELEC" -> "QUEFFÉLEC").
-- Row 136: the OCR merged the end of page 163 with the first entry of
-- page 164, so "Théorie des groupes" is DELCOURT J. (Dunod).
-- Safe to re-run: it does nothing once the notes are replaced, and aborts
-- without changes if only some of the 14 books are still marked.
-- ============================================================

BEGIN;

CREATE TEMP TABLE completion (
    source_row_number INTEGER NOT NULL,
    title TEXT NOT NULL,
    authors TEXT NOT NULL,
    publisher TEXT NOT NULL,
    pdf_page INTEGER NOT NULL
) ON COMMIT DROP;

INSERT INTO completion (source_row_number, title, authors, publisher, pdf_page) VALUES
(55,  'Discrete mathematics',                   'BIGGS N.L.',                                  'Oxford Science Publications', 158),
(68,  'Mathématique L1',                        'BROUZET J.C.; ELSNER B.; KACZMAREK L.',       'Pearson Education',           159),
(80,  'Éléments de théorie des groupes',        'CALAIS J.',                                   'PUF',                         160),
(136, 'Théorie des groupes',                    'DELCOURT J.',                                 'Dunod',                       164),
(162, 'Fourier series and integrals',           'DYM H.; McKEAN H.P.',                         'Academic Press',              166),
(202, 'Modern computer algebra',                'GATHEN (von zur) J.; GERHARD J.',             'Cambridge University Press',  169),
(227, 'Cours de probabilités',                  'HAMMAD P.',                                   'Cujas',                       171),
(255, 'Fourier analysis',                       'KÖRNER T.W.',                                 'Cambridge',                   173),
(310, 'Mathématiques pour le calcul formel',    'MIGNOTTE M.',                                 'PUF',                         177),
(335, 'Algèbre, arithmétique et MAPLE',         'PERRIN-RIOU B.',                              'Cassini',                     179),
(349, 'Analyse complexe et applications',       'QUEFFÉLEC H.; QUEFFÉLEC M.',                  'Calvage & Mounet',            180),
(361, 'Exercices de calcul différentiel',       'RIDEAU F.',                                   'Hermann',                     181),
(391, 'Théorie algébrique des nombres',         'SAMUEL P.',                                   'Hermann',                     183),
(435, 'Generatingfunctionology',                'WILF H.',                                     'Academic Press',              187);


DO $$
DECLARE
    expected_books INTEGER;
    marked_books INTEGER;
    updated_books INTEGER;
BEGIN
    SELECT COUNT(*) INTO expected_books FROM completion;

    CREATE TEMP TABLE targets ON COMMIT DROP AS
    SELECT b.book_id, c.authors, c.publisher, c.pdf_page
    FROM completion c
    JOIN import_row r ON r.source_row_number = c.source_row_number
    JOIN import_batch ib ON ib.batch_id = r.batch_id
                        AND ib.source_filename = 'agreg.org__data__uploads__rapports__rapport_2026.csv'
    JOIN book_source s ON s.import_row_id = r.import_row_id
    JOIN book b ON b.book_id = s.book_id AND b.title = c.title
    WHERE b.notes LIKE 'Check the PDF%';

    SELECT COUNT(*) INTO marked_books FROM targets;

    IF marked_books = 0 THEN
        RAISE NOTICE 'Nothing to do: no listed book is still marked "Check the PDF".';
        RETURN;
    END IF;

    IF marked_books <> expected_books THEN
        RAISE EXCEPTION 'Expected % marked books but found %; aborting without changes.',
            expected_books, marked_books;
    END IF;

    UPDATE book b
    SET authors = t.authors,
        publisher = t.publisher,
        notes = 'Author and publisher completed from the jury report 2026 (agreg.org), page '
                || t.pdf_page || '.'
    FROM targets t
    WHERE b.book_id = t.book_id;

    GET DIAGNOSTICS updated_books = ROW_COUNT;
    RAISE NOTICE '% books completed.', updated_books;
END;
$$;

COMMIT;

SELECT COUNT(*) AS books_still_to_check_in_the_pdf
FROM book
WHERE notes LIKE 'Check the PDF%';

SELECT book_id, title, authors, publisher
FROM book
WHERE notes LIKE 'Author and publisher completed from the jury report%'
ORDER BY book_id;
