CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 1034 AS keep_id, ARRAY[2607] AS retired_ids,
       'élémentsdethéoriedesanneaux' AS title_key, ARRAY['PUF'] AS publishers,
       'Josette CALAIS' AS credit, ARRAY[157] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 1034 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       2002::int AS new_year, '9782130523529'::text AS new_isbn,
       'Printed PUF edition, 2002, according to university library catalogues; confirmed by PUF.' AS reason,
       'Duplicate 2607 merged. University library catalogues identify the PUF print edition as 2002. The university catalogue confirms ISBN 9782130523529.' AS note;
\ir merge_print_group.inc
