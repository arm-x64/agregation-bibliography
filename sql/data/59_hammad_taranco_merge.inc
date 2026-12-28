CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 713 AS keep_id, ARRAY[2734] AS retired_ids,
       'exercicesdeprobabilités' AS title_key, ARRAY['Cujas'] AS publishers,
       'Pierre HAMMAD; Armand TARANCO' AS credit, ARRAY[445,926] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 713 AS holder, 2 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       NULL::int AS new_year, NULL::text AS new_isbn,
       'Both sources name the same Cujas exercise book. Jury reports corroborate the title and authors, but the printed identifier is invalid.' AS reason,
       'Duplicate 2734 merged. The Cujas title is corroborated by the 2006 and 2018 jury lists; no verified year or ISBN. A malformed number in the later report is not promoted to ISBN.' AS note;
\ir merge_print_group.inc
