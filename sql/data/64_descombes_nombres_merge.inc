CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 611 AS keep_id, ARRAY[2654] AS retired_ids,
       'élémentsdethéoriedesnombres' AS title_key, ARRAY['PUF'] AS publishers,
       'Roger DESCOMBES' AS credit, ARRAY[278] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 611 AS holder, 2 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1986::int AS new_year, '9782130392149'::text AS new_isbn,
       'Printed PUF edition, 1986, according to university library catalogues; confirmed by PUF.' AS reason,
       'Duplicate 2654 merged. University library catalogues identify the PUF print edition as 1986. The university catalogue confirms ISBN 9782130392149.' AS note;
\ir merge_print_group.inc
