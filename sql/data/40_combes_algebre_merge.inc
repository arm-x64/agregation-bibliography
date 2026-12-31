CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 1493 AS keep_id, ARRAY[588] AS retired_ids,
       'algèbreetgéométrie' AS title_key, ARRAY['Bréal'] AS publishers,
       'François COMBES' AS credit, ARRAY[215] AS author_ids,
       1998::int AS old_year, NULL::text AS old_isbn,
       11 AS citations, 588 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       NULL::int AS new_year, NULL::text AS new_isbn,
       'Matching title, author and publisher. The CST library identifies the 1998 Bréal book.' AS reason,
       'Duplicate 588 merged. The CST library identifies the 1998 Bréal book.' AS note;
\ir merge_print_group.inc
