CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 634 AS keep_id, ARRAY[2671] AS retired_ids,
       'quelquesaspectsdesmathématiquesactuelles' AS title_key, ARRAY['Ellipses'] AS publishers,
       'Aziz EL KACIMI ALAOUI; Hervé QUEFFÉLEC; Carlos SACRÉ; Valerio VASSALLO' AS credit, ARRAY[322,763,836,961] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 634 AS holder, 3 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1998::int AS new_year, '9782729868352'::text AS new_isbn,
       'Printed Ellipses edition, 1998, according to university library catalogues; confirmed by Publimath.' AS reason,
       'Duplicate 2671 merged. University library catalogues identify the Ellipses print edition as 1998. Publimath confirms ISBN 9782729868352.' AS note;
\ir merge_print_group.inc
