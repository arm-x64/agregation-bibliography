CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 791 AS keep_id, ARRAY[2801] AS retired_ids,
       'algèbrelinéaireetgéométrieclassiqueexercices' AS title_key, ARRAY['Masson'] AS publishers,
       'Marie-Paule MALLIAVIN; André WARUSFEL' AS credit, ARRAY[612,980] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 791 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       NULL::int AS new_year, '9782225686408'::text AS new_isbn,
       'Both sources name the Masson exercises volume; a jury report confirms its ISBN 9782225686408. The course volume is separate.' AS reason,
       'Duplicate 2801 merged. The jury report identifies the Masson exercises volume, ISBN 9782225686408; the course volume is separate. Publication year remains unspecified.' AS note;
\ir merge_print_group.inc
