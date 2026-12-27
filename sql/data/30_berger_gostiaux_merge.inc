CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 512 AS keep_id, ARRAY[2586] AS retired_ids,
       'géométriedifférentielle' AS title_key, ARRAY['Armand Colin'] AS publishers,
       'Marcel BERGER; Bernard GOSTIAUX' AS credit, ARRAY[93,408] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 512 AS holder, 2 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1972::int AS new_year, NULL::text AS new_isbn,
       'Printed Armand Colin edition, 1972, according to university library catalogues; distinct from later Springer publications.' AS reason,
       'Duplicate 2586 merged. University library catalogues identify the Armand Colin print edition as 1972. No ISBN assigned.' AS note;
\ir merge_print_group.inc
