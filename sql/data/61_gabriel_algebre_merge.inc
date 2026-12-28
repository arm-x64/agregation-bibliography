CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 671 AS keep_id, ARRAY[2700] AS retired_ids,
       'matricesgéométriealgèbrelinéaire' AS title_key, ARRAY['Cassini'] AS publishers,
       'Pierre GABRIEL' AS credit, ARRAY[372] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 671 AS holder, 3 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       2001::int AS new_year, '9782842250188'::text AS new_isbn,
       'Printed Cassini edition, 2001, according to university library catalogues; confirmed by Cassini.' AS reason,
       'Duplicate 2700 merged. University library catalogues identify the Cassini print edition as 2001. The university catalogue confirms ISBN 9782842250188.' AS note;
\ir merge_print_group.inc
