CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 613 AS keep_id, ARRAY[2657] AS retired_ids,
       'exercicescorrigésdemathématiquesposésàloraldesensitome2' AS title_key, ARRAY['Ellipses'] AS publishers,
       'Christian DEVANZ; M''Hamed ELHODAÏBI' AS credit, ARRAY[281,325] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 613 AS holder, 4 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1988::int AS new_year, '9782729888398'::text AS new_isbn,
       'Printed Ellipses edition, 1988, according to university library catalogues; ISBN 9782729888398 verified in BnF.' AS reason,
       'Duplicate 2657 merged. University library catalogues identify the Ellipses print edition as 1988. BnF confirms ISBN 9782729888398.' AS note;
\ir merge_print_group.inc
