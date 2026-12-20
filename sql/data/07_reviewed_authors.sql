-- From repo root, psql -X -f sql/data/07_reviewed_authors.sql < decisions.tsv
-- Set -v apply=1 only after checking the preview. No global author substitutions.
\set ON_ERROR_STOP on
\if :{?apply}
\else
  \set apply 0
\endif
BEGIN;
SET LOCAL lock_timeout = '5s';
CREATE TEMP TABLE baseline (
    book_id bigint PRIMARY KEY, authors text, title text, volume text, publisher text,
    publication_year integer, edition_label text, isbn text, subtitle text, spellings text
) ON COMMIT DROP;
\copy baseline FROM 'data/review/authors/baseline.tsv' WITH (FORMAT csv, DELIMITER E'\t', HEADER true)
CREATE TEMP TABLE decision (
    book_id bigint PRIMARY KEY REFERENCES baseline,
    proposed text NOT NULL CHECK (btrim(proposed) <> ''),
    evidence text NOT NULL CHECK (btrim(evidence) <> '')
) ON COMMIT DROP;
\copy decision FROM pstdin WITH (FORMAT csv, DELIMITER E'\t', QUOTE E'\x01')
LOCK TABLE book IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE audit ON COMMIT DROP AS
SELECT d.book_id, b.authors AS original, d.proposed, b.title, d.evidence
FROM decision d JOIN book b USING (book_id);
DO $$
DECLARE
    r record;
BEGIN
    IF NOT EXISTS (SELECT FROM decision) THEN RAISE EXCEPTION 'Empty review'; END IF;
    FOR r IN
        SELECT d.*, s.authors AS old_name, b.authors AS current_name,
               b.book_id IS NOT NULL AND
               (b.title,b.volume,b.publisher,b.publication_year,b.edition_label,b.isbn,b.subtitle)
               IS NOT DISTINCT FROM
               (s.title,s.volume,s.publisher,s.publication_year,s.edition_label,s.isbn,s.subtitle) AS matched
        FROM decision d JOIN baseline s USING (book_id)
        LEFT JOIN book b USING (book_id)
        ORDER BY d.proposed, d.book_id
    LOOP
        IF NOT r.matched OR (r.current_name IS DISTINCT FROM r.old_name
                            AND (r.proposed = '?' OR r.current_name IS DISTINCT FROM r.proposed)) THEN
            RAISE EXCEPTION 'Changed metadata or missing book %', r.book_id;
        END IF;
        IF r.proposed = '?' OR r.current_name = r.proposed THEN CONTINUE; END IF;
        UPDATE book SET authors = r.proposed WHERE book_id = r.book_id;
    END LOOP;
END $$;
SELECT count(*) AS reviewed, count(*) FILTER (WHERE proposed = '?') AS deferred,
       count(*) FILTER (WHERE proposed <> '?' AND original IS DISTINCT FROM proposed) AS changed
FROM audit;
\if :apply
    COMMIT;
\else
    ROLLBACK;
\endif
