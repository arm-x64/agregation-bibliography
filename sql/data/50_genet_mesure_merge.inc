CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 679 AS keep_id, ARRAY[2703] AS retired_ids,
       'mesureetintégrationthéorieélémentairecoursetexercicesrésolus' AS title_key, ARRAY['Vuibert'] AS publishers,
       'Jean GENET' AS credit, ARRAY[386] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 679 AS holder, 2 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1976::int AS new_year, '9782711722044'::text AS new_isbn,
       'Printed Vuibert edition, 1976, according to university library catalogues; confirmed by the digitized Vuibert book; distinct from the multiple-author exercise collection.' AS reason,
       'Duplicate 2703 merged. University library catalogues identify the Vuibert print edition as 1976. The digitized Vuibert book catalogue gives ISBN 9782711722044.' AS note;
\ir merge_print_group.inc
