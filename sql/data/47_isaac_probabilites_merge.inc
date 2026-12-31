CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 729 AS keep_id, ARRAY[2748] AS retired_ids,
       'uneinitiationauxprobabilitéstradrmansuy' AS title_key, ARRAY['Vuibert Springer','Vuibert-Springer'] AS publishers,
       'Richard ISAAC' AS credit, ARRAY[483] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 729 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       NULL::int AS new_year, '9782711771691'::text AS new_isbn,
       'Both sources name the French translation by Roger Mansuy; print ISBN 9782711771691 is corroborated by two university catalogues, which differ on year (2005 / 2006).' AS reason,
       'Duplicate 2748 merged. Both sources identify the French translation by Roger Mansuy. The catalogues give 2005 and 2006 for the same print ISBN; publication year remains unspecified.' AS note;
\ir merge_print_group.inc
