CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 511 AS keep_id, ARRAY[2585] AS retired_ids,
       'problèmesdegéométriecommentésetrédigés' AS title_key, ARRAY['Cédic/Nathan'] AS publishers,
       'Marcel BERGER; Jean-Pic BERRY; Pierre PANSU; Xavier SAINT-RAYMOND' AS credit, ARRAY[93,99,715,843] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 511 AS holder, 3 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1982::int AS new_year, NULL::text AS new_isbn,
       'Printed Cédic/Nathan edition, 1982, according to university library catalogues; the BnF identifies it as volume 6 of Géométrie.' AS reason,
       'Duplicate 2585 merged. University library catalogues identify the Cédic/Nathan print edition as 1982. The BnF credits Marcel Berger with the collaboration of Jean-Pic Berry, Pierre Pansu and Xavier Saint-Raymond. Existing person links and source text are retained.' AS note;
\ir merge_print_group.inc
