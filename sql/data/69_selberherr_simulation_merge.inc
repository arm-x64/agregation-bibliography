CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 912 AS keep_id, ARRAY[2887] AS retired_ids,
       'simulationofsemiconductordevicesandprocesses' AS title_key, ARRAY['Springer'] AS publishers,
       'Siegfried SELBERHERR; Hannes STIPPEL; Ernst STRASSER' AS credit, ARRAY[873,908,913] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 912 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1993::int AS new_year, NULL::text AS new_isbn,
       'Printed Springer edition, 1993, according to university library catalogues; confirmed by Springer.' AS reason,
       'Duplicate 2887 merged. University library catalogues identify the Springer print edition as 1993. The university catalogue confirms ISBN 9782130392149.' AS note;
\ir merge_print_group.inc
