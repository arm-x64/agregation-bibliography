CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 682 AS keep_id, ARRAY[2705] AS retired_ids,
       'algèbrecommutative' AS title_key, ARRAY['Masson'] AS publishers,
       'Rémi GOBLOT' AS credit, ARRAY[400] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 682 AS holder, 2 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1996::int AS new_year, '9782225853081'::text AS new_isbn,
       'Printed Cassini edition, 1996, according to university library catalogues; confirmed by Cassini.' AS reason,
       'Duplicate 2705 merged. University library catalogues identify the Cassini print edition as 1996. The university catalogue confirms ISBN 9782225853081.' AS note;
\ir merge_print_group.inc
