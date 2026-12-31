CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 1443 AS keep_id, ARRAY[515] AS retired_ids,
       'équationsdifférentielles' AS title_key, ARRAY['Cassini'] AS publishers,
       'Florent BERTHELIN' AS credit, ARRAY[101] AS author_ids,
       2017::int AS old_year, NULL::text AS old_isbn,
       6 AS citations, 515 AS holder, 3 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       NULL::int AS new_year, '9782842252298'::text AS new_isbn,
       'Matching title, author and publisher. Cassini confirms the 2017 publication and ISBN 9782842252298.' AS reason,
       'Duplicate 515 merged. Cassini confirms the 2017 publication and ISBN 9782842252298.' AS note;
\ir merge_print_group.inc
