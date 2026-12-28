CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 3057 AS keep_id, ARRAY[905] AS retired_ids,
       'analysenumériqueuneapprochemathématique' AS title_key, ARRAY['Dunod'] AS publishers,
       'Michelle SCHATZMAN' AS credit, ARRAY[858] AS author_ids,
       2004::int AS old_year, NULL::text AS old_isbn,
       3 AS citations, 905 AS holder, 2 AS copies,
       NULL::text AS new_title, '2e édition'::text AS new_edition,
       NULL::int AS new_year, '9782100487325'::text AS new_isbn,
       'Matching title, author and publisher. Dunod identifies the 2004 second edition, ISBN 9782100487325. The 1991 InterÉditions book is distinct.' AS reason,
       'Duplicate 905 merged. The CST library identifies the 2004 Dunod book.' AS note;
\ir merge_print_group.inc
