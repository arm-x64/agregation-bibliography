CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 878 AS keep_id, ARRAY[2866] AS retired_ids,
       'théoriedesséries2sériesentières' AS title_key, ARRAY['Cédic/Nathan'] AS publishers,
       'Robert ROLLAND' AS credit, ARRAY[808] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 878 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1979::int AS new_year, '9782712407131'::text AS new_isbn,
       'Printed Cédic/Nathan edition, 1979, according to university library catalogues; the author confirms volume 2, ISBN-10 271240713X.' AS reason,
       'Duplicate 2866 merged. University library catalogues identify the Cédic/Nathan print edition as 1979. The author confirms ISBN-10 271240713X and notes collaboration from Yves Chevallard; volume 1 is separate.' AS note;
\ir merge_print_group.inc
