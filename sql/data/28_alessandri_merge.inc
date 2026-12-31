CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 1479 AS keep_id, ARRAY[449,2534] AS retired_ids,
       'thèmesdegéométrie' AS title_key, ARRAY['Dunod'] AS publishers,
       'Michel ALESSANDRI' AS credit, ARRAY[16] AS author_ids,
       1999::int AS old_year, NULL::text AS old_isbn,
       8 AS citations, 449 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       NULL::int AS new_year, '9782100045563'::text AS new_isbn,
       'Matching title, author and publisher. Publimath identifies the 1999 Dunod book, ISBN-10 2100045563.' AS reason,
       'Duplicates 449 and 2534 merged. Publimath records ISBN-10 2100045563 for the 1999 Dunod book; original undated citations are preserved.' AS note;
\ir merge_print_group.inc
