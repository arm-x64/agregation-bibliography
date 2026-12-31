CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 606 AS keep_id, ARRAY[2651] AS retired_ids,
       'catastrophesetbifurcations' AS title_key, ARRAY['Ellipses'] AS publishers,
       'Michel DEMAZURE' AS credit, ARRAY[273] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 606 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1989::int AS new_year, '9782729889463'::text AS new_isbn,
       'Printed Ellipses edition, 1989, according to university library catalogues; confirmed by Ellipses.' AS reason,
       'Duplicate 2651 merged. University library catalogues identify the Ellipses print edition as 1989. The university catalogue confirms ISBN 9782729889463.' AS note;
\ir merge_print_group.inc
