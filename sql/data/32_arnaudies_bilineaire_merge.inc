CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 468 AS keep_id, ARRAY[2552] AS retired_ids,
       'exercicesrésolusdalgèbrebilinéaireetgéométrieducoursdemathématiquestome4' AS title_key, ARRAY['Dunod'] AS publishers,
       'Jean-Marie ARNAUDIÈS; Pierre DELEZOIDE; Henri FRAYSSE' AS credit, ARRAY[32,268,362] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 468 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1996::int AS new_year, NULL::text AS new_isbn,
       'Printed Dunod edition, 1996, according to university library catalogues; the two source records both specify tome 4.' AS reason,
       'Duplicate 2552 merged. University library catalogues identify the Dunod print edition as 1996. No ISBN assigned.' AS note;
\ir merge_print_group.inc
