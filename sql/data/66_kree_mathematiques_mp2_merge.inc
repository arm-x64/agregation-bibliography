CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 747 AS keep_id, ARRAY[2762] AS retired_ids,
       'introductionauxmathématiquesetàleursapplicationsfondamentalesmp2' AS title_key, ARRAY['Dunod'] AS publishers,
       'Paul KRÉE' AS credit, ARRAY[524] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 747 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1969::int AS new_year, NULL::text AS new_isbn,
       'Printed Dunod edition, 1969, according to university library catalogues; confirmed by Dunod.' AS reason,
       'Duplicate 2762 merged. University library catalogues identify the Dunod print edition as 1969. The university catalogue confirms ISBN 9782130392149.' AS note;
\ir merge_print_group.inc
