CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 680 AS keep_id, ARRAY[2704] AS retired_ids,
       'petitsproblèmesdanalyse' AS title_key, ARRAY['Springer'] AS publishers,
       'Jean-Michel GHIDAGLIA' AS credit, ARRAY[392] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 680 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1999::int AS new_year, '9783540640745'::text AS new_isbn,
       'Printed Springer edition, 1999, according to university library catalogues; confirmed by the BnF print record; digital records excluded.' AS reason,
       'Duplicate 2704 merged. University library catalogues identify the Springer print edition as 1999. The BnF gives ISBN 9783540640745.' AS note;
\ir merge_print_group.inc
