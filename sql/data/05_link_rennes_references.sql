-- Three confirmed references on p. 17 of Le Barbenchon's ref.pdf.
-- See data/review/rennes_references.md. Keep the original raw_data unchanged.
-- psql defaults to a rehearsal. Pass -v apply=1 to commit.
\set ON_ERROR_STOP on
\if :{?apply}
\else
  \set apply 0
\endif
BEGIN;
SET LOCAL lock_timeout = '5s';
LOCK TABLE book, book_source, import_row, import_batch IN SHARE ROW EXCLUSIVE MODE;

CREATE TEMP TABLE refs (
    row_no integer PRIMARY KEY, source_author text, citation text,
    catalog_title text, catalog_authors text, citation_note text
) ON COMMIT DROP;
INSERT INTO refs VALUES
(21, 'Carton', 'CAR14', 'Langages formels, Calculabilité et Complexité', 'Carton',
 'Langages formels, calculabilité et complexité (Vuibert, 2014)'),
(22, 'Cormen', 'CLRS10', 'Algorithmique. 3ème', 'CORMEN, Thomas H. et al.',
 'Algorithmique (Dunod, 2010, 3e édition)'),
(23, 'Lassaigne et Rougemont', 'LDR93', 'Logique et fondements de l''informatique', 'Rougemont, Lassaigne',
 'Logique et fondements de l’informatique (Hermes Science Publications, 1993)');

-- Resolve by source position and exact book details, independent of generated IDs.
-- The primary key also rejects ambiguous matches or duplicate import batches.
CREATE TEMP TABLE matches (
    row_no integer PRIMARY KEY, import_row_id uuid UNIQUE NOT NULL, book_id bigint UNIQUE NOT NULL
) ON COMMIT DROP;
INSERT INTO matches
SELECT f.row_no, c.import_row_id, b.book_id
FROM refs f
JOIN import_book_candidate c ON c.source_row_number = f.row_no
    AND c.source_filename = 'perso.ens-rennes.fr__pierre.le-barbenchon__ref.csv'
    AND c.author_raw = f.source_author AND c.title_raw IS NULL
JOIN book b ON b.title = f.catalog_title AND b.authors = f.catalog_authors
    AND b.volume IS NULL AND b.subtitle IS NULL AND b.isbn IS NULL
    AND b.edition_label IS NULL AND b.publication_year IS NULL
    AND b.publisher IS NOT DISTINCT FROM CASE WHEN f.row_no = 22 THEN 'Dunod' END;

DO $$
BEGIN
    IF (SELECT count(*) FROM matches) <> 3 THEN
        RAISE EXCEPTION 'Source rows or catalog entries differ from the reviewed references';
    END IF;
    IF EXISTS (
        SELECT FROM matches m JOIN import_row r USING (import_row_id)
        WHERE r.processing_status <> 'REVIEW_REQUIRED'
           OR EXISTS (SELECT FROM book_source s WHERE s.import_row_id = r.import_row_id)
    ) THEN
        RAISE EXCEPTION 'At least one reference was already handled. No changes made';
    END IF;
END $$;

INSERT INTO book_source (book_id, import_row_id)
SELECT book_id, import_row_id FROM matches;

UPDATE import_row r
SET processing_status = 'REVIEWED',
    processing_notes = concat_ws(E'\n', r.processing_notes,
        format('Title confirmed. Le Barbenchon p. 17 [%s] %s. Linked to book %s.',
               f.citation, f.citation_note, m.book_id))
FROM matches m JOIN refs f USING (row_no)
WHERE r.import_row_id = m.import_row_id;

SELECT m.row_no, f.citation, r.processing_status, s.book_id, b.title
FROM matches m JOIN refs f USING (row_no)
JOIN import_row r USING (import_row_id)
JOIN book_source s USING (book_id, import_row_id)
JOIN book b USING (book_id)
ORDER BY m.row_no;

SELECT (SELECT count(*) FROM book) AS books,
       (SELECT count(*) FROM book_source) AS source_links,
       (SELECT count(*) FROM import_row WHERE processing_status = 'REVIEW_REQUIRED') AS unresolved;
\if :apply
    COMMIT;
\else
    ROLLBACK;
\endif
