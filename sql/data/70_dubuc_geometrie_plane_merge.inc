CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 628 AS keep_id, ARRAY[2665] AS retired_ids,
       'géométrieplane' AS title_key, ARRAY['PUF'] AS publishers,
       'Serge DUBUC' AS credit, ARRAY[300] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 628 AS holder, 4 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1971::int AS new_year, '9782130316688'::text AS new_isbn,
       'Printed PUF edition, 1971, according to university library catalogues; confirmed by PUF.' AS reason,
       'Duplicate 2665 merged. University library catalogues identify the PUF print edition as 1971. The university catalogue confirms ISBN 9782130316688.' AS note;
\ir merge_print_group.inc
