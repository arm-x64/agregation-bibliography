CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 556 AS keep_id, ARRAY[2611] AS retired_ids,
       'calculdifférentiel1971' AS title_key, ARRAY['Hermann'] AS publishers,
       'Henri CARTAN' AS credit, ARRAY[166] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 556 AS holder, 5 AS copies,
       'Calcul différentiel'::text AS new_title, NULL::text AS new_edition,
       1971::int AS new_year, NULL::text AS new_isbn,
       'Printed Hermann edition, 1971, according to university library catalogues; both citations specify the year in the title. Do not assign the English translation ISBN.' AS reason,
       'Duplicate 2611 merged. University library catalogues identify the Hermann print edition as 1971. No ISBN assigned.' AS note;
\ir merge_print_group.inc
