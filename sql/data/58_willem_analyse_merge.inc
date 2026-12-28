CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 950 AS keep_id, ARRAY[2924] AS retired_ids,
       'analysefonctionnelleélémentaire' AS title_key, ARRAY['Cassini'] AS publishers,
       'Michel WILLEM' AS credit, ARRAY[991] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 950 AS holder, 3 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       2003::int AS new_year, '9782842250669'::text AS new_isbn,
       'Printed Cassini edition, 2003, according to university library catalogues; confirmed by Cassini.' AS reason,
       'Duplicate 2924 merged. University library catalogues identify the Cassini print edition as 2003. Cassini confirms ISBN 9782842250669.' AS note;
\ir merge_print_group.inc
