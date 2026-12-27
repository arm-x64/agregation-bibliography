CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 521 AS keep_id, ARRAY[2590] AS retired_ids,
       'lescorpsnoncommutatifs' AS title_key, ARRAY['PUF'] AS publishers,
       'André BLANCHARD' AS credit, ARRAY[111] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 521 AS holder, 5 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1972::int AS new_year, NULL::text AS new_isbn,
       'Printed PUF edition, 1972, according to university library catalogues; confirmed by the CIRM institutional catalogue.' AS reason,
       'Duplicate 2590 merged. University library catalogues identify the PUF print edition as 1972. No ISBN assigned.' AS note;
\ir merge_print_group.inc
