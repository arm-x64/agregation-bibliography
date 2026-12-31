CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 736 AS keep_id, ARRAY[2754] AS retired_ids,
       'géométriedescourbesetdessurfaces' AS title_key, ARRAY['Hermann'] AS publishers,
       'Yvan KERBRAT; Jean-Marc BRAEMER' AS credit, ARRAY[504,139] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 736 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1976::int AS new_year, '9782705658410'::text AS new_isbn,
       'Printed Hermann edition, 1976, according to university library catalogues; confirmed by the ISAE-ENSMA university catalogue.' AS reason,
       'Duplicate 2754 merged. University library catalogues identify the Hermann print edition as 1976. The ISAE-ENSMA library confirms ISBN 9782705658410.' AS note;
\ir merge_print_group.inc
