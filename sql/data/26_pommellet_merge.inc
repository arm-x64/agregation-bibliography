CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 1344 AS keep_id, ARRAY[847,2850] AS retired_ids,
       'agrégationdemathématiquescoursdanalyse' AS title_key, ARRAY['Ellipses'] AS publishers,
       'Alain POMMELLET' AS credit, ARRAY[748] AS author_ids,
       1994::int AS old_year, '9782729894160'::text AS old_isbn,
       4 AS citations, 847 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       NULL::int AS new_year, NULL::text AS new_isbn,
       'Matching full title, author initial and publisher. Ellipses confirms Alain Pommellet, 1994, ISBN 9782729894160; original citation text is retained.' AS reason,
       'Duplicates 847 and 2850 merged. The publisher confirms Alain Pommellet; the André spelling remains in its original citation.' AS note;
\ir merge_print_group.inc
