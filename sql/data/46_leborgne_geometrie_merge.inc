CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 764 AS keep_id, ARRAY[2774] AS retired_ids,
       'calculdifférentieletgéométrie' AS title_key, ARRAY['PUF'] AS publishers,
       'Daniel LEBORGNE' AS credit, ARRAY[563] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 764 AS holder, 3 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1982::int AS new_year, '9782130374954'::text AS new_isbn,
       'Printed PUF edition, 1982, according to university library catalogues; confirmed by the BnF and the university catalogue.' AS reason,
       'Duplicate 2774 merged. University library catalogues identify the PUF print edition as 1982. The BnF and Mostaganem university catalogue confirm ISBN 9782130374954.' AS note;
\ir merge_print_group.inc
