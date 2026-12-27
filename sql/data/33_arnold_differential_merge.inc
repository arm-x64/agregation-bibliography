CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 478 AS keep_id, ARRAY[2558] AS retired_ids,
       'chapitresupplémentairedelathéoriedeséquationsdifférentiellesordinaires' AS title_key, ARRAY['MIR'] AS publishers,
       'Vladimir ARNOLD' AS credit, ARRAY[34] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 478 AS holder, 2 AS copies,
       'Chapitres supplémentaires de la théorie des équations différentielles ordinaires'::text AS new_title, NULL::text AS new_edition,
       1980::int AS new_year, NULL::text AS new_isbn,
       'Printed MIR edition, 1980, according to university library catalogues; the same title and publisher appear in both citations.' AS reason,
       'Duplicate 2558 merged. University library catalogues identify the MIR print edition as 1980. No ISBN assigned.' AS note;
\ir merge_print_group.inc
