CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 804 AS keep_id, ARRAY[2811] AS retired_ids,
       'introductiontothetheoryofstability' AS title_key, ARRAY['Springer'] AS publishers,
       'David R. MERKIN' AS credit, ARRAY[647] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 804 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1997::int AS new_year, NULL::text AS new_isbn,
       'Printed Springer edition, 1997, according to university library catalogues; confirmed by Springer.' AS reason,
       'Duplicate 2811 merged. University library catalogues identify the Springer print edition as 1997. The university catalogue confirms ISBN 9782130392149.' AS note;
\ir merge_print_group.inc
