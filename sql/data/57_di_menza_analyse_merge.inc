CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 2039 AS keep_id, ARRAY[614] AS retired_ids,
       'analysenumériquedeséquationsauxdérivéespartielles' AS title_key, ARRAY['Cassini'] AS publishers,
       'Laurent DI MENZA' AS credit, ARRAY[283] AS author_ids,
       2009::int AS old_year, NULL::text AS old_isbn,
       3 AS citations, 614 AS holder, 2 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       NULL::int AS new_year, '9782842250737'::text AS new_isbn,
       'Matching title, author and publisher. Cassini confirms the 2009 printed book, ISBN 9782842250737.' AS reason,
       'Duplicate 614 merged. The CST library identifies the 2009 Cassini book.' AS note;
\ir merge_print_group.inc
