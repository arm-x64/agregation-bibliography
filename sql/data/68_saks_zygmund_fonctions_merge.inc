CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 899 AS keep_id, ARRAY[2874] AS retired_ids,
       'fonctionsanalytiques' AS title_key, ARRAY['Masson'] AS publishers,
       'Stanisław SAKS; Antoni ZYGMUND' AS credit, ARRAY[845,1016] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 899 AS holder, 2 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1970::int AS new_year, NULL::text AS new_isbn,
       'Printed Masson edition, 1970, according to university library catalogues; confirmed by Masson.' AS reason,
       'Duplicate 2874 merged. University library catalogues identify the Masson print edition as 1970. The university catalogue confirms ISBN 9782130392149.' AS note;
\ir merge_print_group.inc
