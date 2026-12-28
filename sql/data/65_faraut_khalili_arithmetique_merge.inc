CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 647 AS keep_id, ARRAY[2680] AS retired_ids,
       'arithmétiquecoursexercicesettravauxpratiquessurmicroordinateur' AS title_key, ARRAY['Ellipses'] AS publishers,
       'Jacques FARAUT; Elisabeth KHALILI' AS credit, ARRAY[338,506] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 647 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1990::int AS new_year, '9782729890124'::text AS new_isbn,
       'Printed Ellipses edition, 1990, according to university library catalogues; confirmed by Ellipses.' AS reason,
       'Duplicate 2680 merged. University library catalogues identify the Ellipses print edition as 1990. The university catalogue confirms ISBN 9782729890124.' AS note;
\ir merge_print_group.inc
