-- ============================================================
-- data/02_fix_flagged_import_rows.sql
-- Fixes by hand the 22 rows of agreg.org__data__uploads__rapports__rapport_2026.csv that the
-- (now agreg.org__data__uploads__rapports__rapport_2026.csv, renamed by
-- migration 004: on a database already renamed, replace the old name below
-- before re-running) loader flagged REVIEW_REQUIRED (several books merged into one row by the
-- original PDF extraction).
--
-- Source of every value: the "Transcription OCR complète" of each row, whose
-- pattern is "Title- n ex. Publisher". Nothing is guessed:
--   * an author or publisher that is not in the OCR text stays NULL, and the
--     book gets a note to check the original PDF
--       (SELECT * FROM book WHERE notes LIKE 'Check the PDF%');
--   * page-break text ("Agrégation externe de mathématiques Session 2026")
--     is ignored; stuck-together words in row 406 are separated.
--
-- Each book is created, linked to its row (book_source) and given its copies
-- at 'Exam center library'. The row becomes REVIEWED.
-- Safe to re-run: it does nothing once the rows are no longer REVIEW_REQUIRED,
-- and it aborts without changes if only some of them still are.
-- ============================================================

BEGIN;

CREATE TEMP TABLE fix (
    seq INTEGER GENERATED ALWAYS AS IDENTITY,
    source_row_number INTEGER NOT NULL,
    title TEXT NOT NULL,
    volume TEXT,
    authors TEXT,
    publisher TEXT,
    copies INTEGER NOT NULL
) ON COMMIT DROP;

INSERT INTO fix (source_row_number, title, volume, authors, publisher, copies) VALUES
-- Row 28
(28, 'Calcul différentiel', NULL, 'AVEZ A.', 'Masson', 2),
(28, 'MATHS MPSI-MP2I', NULL, 'BAGES M. & AL.', 'Dunod', 1),
-- Row 55
(55, 'Mathematical statistics', NULL, 'BICKEL P.J.; DOKSUM K.A.', 'Prentice Hall', 1),
(55, 'Discrete mathematics', NULL, NULL, NULL, 1),
-- Row 68
(68, 'Algorithmes efficaces en calcul formel', NULL, 'BOSTAN A.; CHYZAK F.; GIUSTI M.; LEBTRETON R.; LECERF G.; SALVY B.; SCHOST E.', 'Frédéric Chyzak', 2),
(68, 'Mathématique L1', NULL, NULL, NULL, 1),
-- Row 80
(80, 'Éléments de théorie des anneaux', NULL, 'CALAIS J.', 'PUF', 1),
(80, 'Éléments de théorie des groupes', NULL, NULL, 'PUF', 1),
-- Row 112 (the title of the set is missing in the OCR: only the two volumes remain)
(112, 'Algèbre', '1', 'CHRISTOL G.; PILIBOSSIAN P.; YAMMINE S.', 'Ellipses', 1),
(112, 'Algèbre', '2', 'CHRISTOL G.; PILIBOSSIAN P.; YAMMINE S.', 'Ellipses', 2),
-- Row 127
(127, 'Probabilités et Statistiques 1. Problèmes à temps fixe', NULL, 'DACUNHA-CASTELLE D.; DUFLO M.', 'Masson', 2),
(127, 'Exercices de Probabilités et Statistiques 1. Problèmes à temps fixe', NULL, 'DACUNHA-CASTELLE D.; DUFLO M.', 'Masson', 1),
-- Row 133
(133, 'Invitation aux formes quadratiques', NULL, 'DE SEGUINS PAZZIS C.', 'Calvage & Mounet', 3),
(133, 'Précis de mathématiques. Probabilités, statistiques 2e année', NULL, 'DEGRAVE', 'Bréal', 1),
-- Row 136
(136, 'Introduction à la théorie des nombres', NULL, 'DE KONNINCK J.M.; MERCIER A.', 'Modulo', 1),
(136, 'Théorie des groupes', NULL, NULL, NULL, 2),
-- Row 160
(160, 'Histoire de l’analyse. Autour de la notion de limite et de ses voisinages', NULL, 'DUGAC P.', 'Vuibert', 1),
(160, 'Modélisation à l’oral de l’agrégation de calcul scientifique', NULL, 'DUMAS L.', 'Ellipses', 1),
-- Row 162
(162, 'Probabilités et statistiques', NULL, 'DUPONT G.', 'Dunod', 2),
(162, 'Fourier series and integrals', NULL, NULL, NULL, 1),
-- Row 202
(202, 'Groupes et géométrie pour l’agrégation', NULL, 'GARNIER J.-M.', 'Ellipses', 4),
(202, 'Modern computer algebra', NULL, NULL, NULL, 1),
-- Row 227
(227, 'Exercices corrigés posés à l’oral des ENSI', 'Tome 1 Analyse', 'HABSIEGER L.; MARTEL V.', 'Ellipses', 7),
(227, 'Cours de probabilités', NULL, NULL, NULL, 3),
-- Row 255
(255, 'Exercises in Fourier analysis', NULL, 'KÖRNER T.W.', 'Cambridge', 1),
(255, 'Fourier analysis', NULL, NULL, NULL, 2),
-- Row 310
(310, 'Séries, intégrales et probabilités', NULL, 'MEYRE T.', 'IREM Université Paris Diderot', 7),
(310, 'Mathématiques pour le calcul formel', NULL, NULL, 'PUF', 1),
-- Row 328
(328, 'Probabilités', '1 (capes, agrégation)', 'OUVRARD J.Y.', 'Cassini', 4),
(328, 'Probabilités', '2 (maîtrise, agrégation)', 'OUVRARD J.Y.', 'Cassini', 1),
-- Row 335
(335, 'Nombres, mesures et géométrie', NULL, 'PERRIN D.', 'Ellipses', 1),
(335, 'Algèbre, arithmétique et MAPLE', NULL, NULL, NULL, 3),
-- Row 349
(349, 'Topologie', NULL, 'QUEFFÉLEC H.', 'Dunod', 3),
(349, 'Analyse complexe et applications', NULL, NULL, NULL, 1),
-- Row 361
(361, 'Classical topics in complex function theory', NULL, 'REMMERT R.', 'Springer', 1),
(361, 'Exercices de calcul différentiel', NULL, NULL, NULL, 2),
-- Row 365
(365, 'Algèbre pour la licence 3', NULL, 'BOYER P.', 'Dunod', 2),
(365, 'Newton implique Kepler', NULL, 'RITTAUD B.', 'Ellipses', 2),
-- Row 391
(391, 'Géométrie projective', NULL, 'SAMUEL P.', 'PUF', 1),
(391, 'Théorie algébrique des nombres', NULL, NULL, NULL, 3),
-- Row 406 (17 books; the author column of the row only holds SHAPIRO)
(406, 'Introduction to the theory of numbers', NULL, 'SHAPIRO H.N.', 'Dover', 1),
(406, 'Géométrie Projective', NULL, 'SIDLER J.C.', 'Dunod', 1),
(406, 'Geometry, ancient and modern', NULL, 'SILVESTER J.R.', 'Oxford Univ. Press', 1),
(406, 'Topologie et analyse', NULL, 'SKANDALIS G.', 'Dunod', 1),
(406, 'Agrégation interne : Algèbre générale, algèbre linéaire et un peu de géométrie', NULL, 'SKANDALIS G.', 'Calvage & Mounet', 2),
(406, 'Système D - Algèbre générale', NULL, 'SOROSINA E.; METIER P.', 'Dunod', 1),
(406, 'Enumerative combinatorics', 'Volume I', 'STANLEY R.P.', 'Wadsworth & Brooks', 2),
(406, 'Functional Analysis', NULL, 'STEIN E.', 'Princeton', 2),
(406, 'Complex Analysis', NULL, 'STEIN E.', 'Princeton', 2),
(406, 'Fourier Analysis', NULL, 'STEIN E.', 'Princeton', 2),
(406, 'Real Analysis', NULL, 'STEIN E.', 'Princeton', 2),
(406, 'Galois theory', NULL, 'STEWART I.', 'Chapman and Hall', 2),
(406, 'Exercices d’algèbre', NULL, 'SZPIRGLAS A.', 'Cassini', 1),
(406, 'Mathématiques : Algèbre L3', NULL, 'SZPIRGLAS A. et al.', 'Pearson', 1),
(406, 'Cours de Géométrie', NULL, 'TAUVEL P.', 'Dunod', 1),
(406, 'Cours d’algèbre', NULL, 'TAUVEL P.', 'Dunod', 1),
(406, 'Corps commutatifs et théorie de Galois', NULL, 'TAUVEL P.', 'Calvage & Mounet', 1),
-- Row 435
(435, 'A course of modern analysis', NULL, 'WHITTAKER E.T.; WATSON G.N.', 'Cambridge', 3),
(435, 'Generatingfunctionology', NULL, NULL, NULL, 1);


DO $$
DECLARE
    rec RECORD;
    exam_center_id BIGINT;
    new_book_id BIGINT;
    expected_rows INTEGER;
    flagged_rows INTEGER;
BEGIN
    SELECT location_id INTO exam_center_id
    FROM location
    WHERE source_filename = 'agreg.org__data__uploads__rapports__rapport_2026.csv';

    IF exam_center_id IS NULL THEN
        RAISE EXCEPTION 'No location is linked to agreg.org__data__uploads__rapports__rapport_2026.csv';
    END IF;

    SELECT COUNT(DISTINCT source_row_number) INTO expected_rows FROM fix;

    SELECT COUNT(*) INTO flagged_rows
    FROM import_row r
    JOIN import_batch b ON b.batch_id = r.batch_id
    WHERE b.source_filename = 'agreg.org__data__uploads__rapports__rapport_2026.csv'
      AND r.processing_status = 'REVIEW_REQUIRED'
      AND r.source_row_number IN (SELECT source_row_number FROM fix);

    IF flagged_rows = 0 THEN
        RAISE NOTICE 'Nothing to do: these rows are no longer REVIEW_REQUIRED.';
        RETURN;
    END IF;

    IF flagged_rows <> expected_rows THEN
        RAISE EXCEPTION 'Expected % flagged rows but found %; aborting without changes.',
            expected_rows, flagged_rows;
    END IF;

    FOR rec IN
        SELECT f.*, r.import_row_id
        FROM fix f
        JOIN import_row r ON r.source_row_number = f.source_row_number
        JOIN import_batch b ON b.batch_id = r.batch_id
        WHERE b.source_filename = 'agreg.org__data__uploads__rapports__rapport_2026.csv'
        ORDER BY f.seq
    LOOP
        INSERT INTO book (title, volume, authors, publisher, notes)
        VALUES (
            rec.title,
            rec.volume,
            rec.authors,
            rec.publisher,
            CASE WHEN rec.authors IS NULL OR rec.publisher IS NULL
                 THEN 'Check the PDF: author and/or publisher missing in the OCR text.'
            END
        )
        RETURNING book_id INTO new_book_id;

        INSERT INTO book_source (book_id, import_row_id)
        VALUES (new_book_id, rec.import_row_id);

        INSERT INTO book_availability (book_id, location_id, copies)
        VALUES (new_book_id, exam_center_id, rec.copies);
    END LOOP;

    UPDATE import_row
    SET processing_status = 'REVIEWED',
        processing_notes = concat_ws('; ', processing_notes,
            'Fixed by hand: sql/data/02_fix_flagged_import_rows.sql')
    WHERE import_row_id IN (
        SELECT r.import_row_id
        FROM import_row r
        JOIN import_batch b ON b.batch_id = r.batch_id
        WHERE b.source_filename = 'agreg.org__data__uploads__rapports__rapport_2026.csv'
          AND r.source_row_number IN (SELECT source_row_number FROM fix)
    );
END;
$$;

COMMIT;

SELECT processing_status, COUNT(*) AS rows
FROM import_row
GROUP BY processing_status
ORDER BY processing_status;

SELECT COUNT(*) AS books_to_check_in_the_pdf
FROM book
WHERE notes LIKE 'Check the PDF%';
