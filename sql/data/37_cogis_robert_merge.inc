CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 582 AS keep_id, ARRAY[2626] AS retired_ids,
       'audelàdespontsdekönigsbergthéoriedesgraphesproblèmesthéoriealgorithmes' AS title_key, ARRAY['Vuibert'] AS publishers,
       'Olivier COGIS; Claudine ROBERT' AS credit, ARRAY[206,800] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 582 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       2003::int AS new_year, '9782711753215'::text AS new_isbn,
       'Printed Vuibert edition, 2003, according to university library catalogues; ISBN 9782711753215 verified in Publimath.' AS reason,
       'Duplicate 2626 merged. University library catalogues identify the Vuibert print edition as 2003. Publimath confirms ISBN 9782711753215.' AS note;
\ir merge_print_group.inc
