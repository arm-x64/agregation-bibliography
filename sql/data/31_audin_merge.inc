CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 485 AS keep_id, ARRAY[2563] AS retired_ids,
       'géométriedelalicenceàlagrégation' AS title_key, ARRAY['Belin'] AS publishers,
       'Michèle AUDIN' AS credit, ARRAY[45] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 485 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1998::int AS new_year, NULL::text AS new_isbn,
       'Printed Belin edition, 1998, according to university library catalogues; distinct from the Springer English translation.' AS reason,
       'Duplicate 2563 merged. University library catalogues identify the Belin print edition as 1998. No ISBN assigned.' AS note;
\ir merge_print_group.inc
