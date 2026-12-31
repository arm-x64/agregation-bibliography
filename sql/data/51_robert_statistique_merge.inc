CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 877 AS keep_id, ARRAY[2865] AS retired_ids,
       'contesetdécomptesdelastatistiqueuneinitiationparlexemple' AS title_key, ARRAY['Vuibert'] AS publishers,
       'Claudine ROBERT' AS credit, ARRAY[800] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 877 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       2003::int AS new_year, '9782711753208'::text AS new_isbn,
       'Printed Vuibert edition, 2003, according to university library catalogues; confirmed by the contemporary APMEP review; distinct from the previous Diderot title.' AS reason,
       'Duplicate 2865 merged. University library catalogues identify the Vuibert print edition as 2003. The APMEP review gives ISBN 9782711753208.' AS note;
\ir merge_print_group.inc
