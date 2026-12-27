CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 525 AS keep_id, ARRAY[2592] AS retired_ids,
       'fiabilitédessystèmes' AS title_key, ARRAY['Masson'] AS publishers,
       'Jean-Louis BON' AS credit, ARRAY[118] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 525 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1995::int AS new_year, '9782225849923'::text AS new_isbn,
       'Printed Masson edition, 1995, according to university library catalogues; ISBN 9782225849923 verified by the university library catalogue.' AS reason,
       'Duplicate 2592 merged. University library catalogues identify the Masson print edition as 1995. The university library catalogue confirms ISBN 9782225849923.' AS note;
\ir merge_print_group.inc
