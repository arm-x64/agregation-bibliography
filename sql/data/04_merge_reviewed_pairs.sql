-- Only for the reconstructed catalog described by data/review/second_pass/decisions.csv.
-- psql -X -f sql/data/04_merge_reviewed_pairs.sql rolls back by default.
-- After checking the output, pass -v apply=1 to commit the four pairs.
\set ON_ERROR_STOP on
\if :{?apply}
\else
  \set apply 0
\endif

BEGIN;
SET LOCAL search_path = pg_temp, public;
SET LOCAL lock_timeout = '5s';
LOCK TABLE book, book_source, book_availability, dependency IN SHARE ROW EXCLUSIVE MODE;

-- Match both IDs and bibliographic fields. The same IDs can refer to other
-- books on instances loaded with a different locale or CSV ordering.
CREATE TEMP TABLE reviewed (
    id bigint PRIMARY KEY, keep_id bigint NOT NULL, title text, authors text,
    publisher text, edition text, pub_year integer, isbn text, sources int
) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(540, 540, 'Théorie de l’intégration Cours et exercices, 3ème édition', 'BRIANE M.; PAGÈS G.', 'Vuibert', NULL, NULL, NULL, 1),
(2601, 540, 'Théorie de l’intégration. Cours et exercices, 3ème édition', 'BRIANE M., PAGES G.', 'Vuibert', NULL, NULL, NULL, 1),
(782, 782, 'Algèbre pour la licence Cours et exercices (2ème édition)', 'LION G.', 'Vuibert', NULL, NULL, NULL, 1),
(2793, 782, 'Algèbre pour la licence. Cours et exercices (2ème édition)', 'LION G.', 'Vuibert', NULL, NULL, NULL, 1),
(1105, 1105, 'Analyse numérique et équations différentielles', 'Jean-Pierre Demailly', 'EDP Sciences', '4e édition', 2016, '9782759819263', 10),
(1004, 1105, 'Analyse numérique et équations différentielles', 'Jean-Pierre Demailly', 'Éditions EDP Sciences', '4e édition', 2016, '2759819264', 1),
(1014, 1014, 'Les contre-exemples en mathématiques', 'Bertrand Hauchecorne', 'Éditions Ellipses', '2e édition', 2007, '2729834184', 8),
(1350, 1014, 'Les contre-exemples en mathématiques', 'Bertrand Hauchecorne', 'Ellipses', '2', 2007, '9782729834180', 2);

DO $$
BEGIN
    IF (SELECT count(*) FROM book) <> 2513 OR EXISTS (
        SELECT FROM reviewed r LEFT JOIN book b ON b.book_id = r.id
        WHERE b.book_id IS NULL OR b.volume IS NOT NULL OR b.subtitle IS NOT NULL
           OR b.language IS NOT NULL
           OR (b.title, b.authors, b.publisher, b.edition_label, b.publication_year, b.isbn)
              IS DISTINCT FROM (r.title, r.authors, r.publisher, r.edition, r.pub_year, r.isbn)
           OR r.sources <> (SELECT count(*) FROM book_source WHERE book_id = r.id)
    ) THEN
        RAISE EXCEPTION 'Catalog or source counts differ from the eight reviewed records';
    END IF;
    IF EXISTS (SELECT FROM dependency d JOIN reviewed r ON r.id IN (d.book_id, d.prerequisite_id)) THEN
        RAISE EXCEPTION 'Reviewed books have dependencies';
    END IF;
    IF (SELECT count(*) FROM book_availability a JOIN reviewed r ON r.id = a.book_id) <> 2
       OR NOT EXISTS (SELECT FROM book_availability WHERE book_id = 540 AND location_id = 1 AND copies = 3)
       OR NOT EXISTS (SELECT FROM book_availability WHERE book_id = 782 AND location_id = 1 AND copies = 1)
    THEN
        RAISE EXCEPTION 'Holdings differ from the reviewed snapshot';
    END IF;
END $$;

CREATE TEMP TABLE expected_links ON COMMIT DROP AS
SELECT coalesce(r.keep_id, s.book_id) AS book_id, s.import_row_id
FROM book_source s LEFT JOIN reviewed r ON r.id = s.book_id;
CREATE TEMP TABLE original_holdings ON COMMIT DROP AS TABLE book_availability;

-- Only the reviewed labels and identifiers change. Preserve source subjects,
-- previous merge histories, and the equivalent ten-digit identifiers.
UPDATE book AS b SET
    edition_label = CASE b.book_id
        WHEN 540 THEN '3e édition' WHEN 782 THEN '2e édition' ELSE b.edition_label END,
    isbn = CASE WHEN b.book_id = 1014 THEN d.isbn ELSE b.isbn END,
    subject = NULLIF(concat_ws('; ', b.subject, NULLIF(d.subject, b.subject)), ''),
    notes = concat_ws(E'\n', b.notes, NULLIF(d.notes, b.notes),
        CASE WHEN b.book_id = 1014 THEN 'ISBN-10: ' || b.isbn
             WHEN b.book_id = 1105 THEN 'ISBN-10: ' || d.isbn END,
        format('Merged duplicate book(s): %s.', d.book_id))
FROM reviewed r JOIN book d ON d.book_id = r.id
WHERE r.id <> r.keep_id AND b.book_id = r.keep_id;

-- A uniqueness conflict aborts the transaction instead of discarding a link.
UPDATE book_source s SET book_id = r.keep_id
FROM reviewed r WHERE r.id <> r.keep_id AND s.book_id = r.id;

DELETE FROM book b USING reviewed r
WHERE r.id <> r.keep_id AND b.book_id = r.id;

DO $$
BEGIN
    IF (SELECT count(*) FROM book) <> 2509
       OR EXISTS (SELECT FROM book b JOIN reviewed r ON b.book_id = r.id WHERE r.id <> r.keep_id)
       OR EXISTS (
            SELECT FROM reviewed r LEFT JOIN book b ON r.keep_id = b.book_id
            WHERE b.book_id IS NULL OR (b.isbn, b.edition_label) IS DISTINCT FROM
                (CASE r.keep_id WHEN 1105 THEN '9782759819263' WHEN 1014 THEN '9782729834180' END,
                 CASE r.keep_id WHEN 540 THEN '3e édition' WHEN 1105 THEN '4e édition' ELSE '2e édition' END)
       )
    THEN
        RAISE EXCEPTION 'Unexpected final books or edition identifiers';
    END IF;
    IF EXISTS (TABLE expected_links EXCEPT ALL TABLE book_source)
       OR EXISTS (TABLE book_source EXCEPT ALL TABLE expected_links)
       OR EXISTS (TABLE original_holdings EXCEPT ALL TABLE book_availability)
       OR EXISTS (TABLE book_availability EXCEPT ALL TABLE original_holdings)
    THEN
        RAISE EXCEPTION 'Source links or holdings changed unexpectedly';
    END IF;
END $$;

SELECT r.id AS duplicate_id, r.keep_id AS survivor_id, r.sources AS links_moved,
       (SELECT count(*) FROM book_source s WHERE s.book_id = r.keep_id) AS links_after
FROM reviewed r WHERE r.id <> r.keep_id ORDER BY r.keep_id;
SELECT (SELECT count(*) FROM book) AS books,
       (SELECT count(*) FROM book_source) AS source_links,
       (SELECT count(*) FROM book_availability) AS holdings;

\if :apply
    COMMIT;
\else
    ROLLBACK;
\endif
