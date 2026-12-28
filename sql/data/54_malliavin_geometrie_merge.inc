CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 792 AS keep_id, ARRAY[2799] AS retired_ids,
       'géométriedifférentielleintrinsèque' AS title_key, ARRAY['Hermann'] AS publishers,
       'Paul MALLIAVIN' AS credit, ARRAY[613] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 792 AS holder, 2 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1972::int AS new_year, '9782705656966'::text AS new_isbn,
       'Printed Hermann edition, 1972, according to university library catalogues; confirmed by the BnF and the university catalogue.' AS reason,
       'Duplicate 2799 merged. University library catalogues identify the Hermann print edition as 1972. The BnF and Sétif university catalogue confirm ISBN 9782705656966.' AS note;
\ir merge_print_group.inc
