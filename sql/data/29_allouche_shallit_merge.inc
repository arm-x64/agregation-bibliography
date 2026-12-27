CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 452 AS keep_id, ARRAY[2535] AS retired_ids,
       'automaticsequencestheoryapplicationsgeneralizations' AS title_key, ARRAY['Cambridge'] AS publishers,
       'Jean-Paul ALLOUCHE; Jeffrey SHALLIT' AS credit, ARRAY[19,880] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 452 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       2003::int AS new_year, '9780521823326'::text AS new_isbn,
       'Matching title, author and publisher. Cambridge confirms the 2003 hardback and ISBN 9780521823326.' AS reason,
       'Duplicate 2535 merged. Cambridge confirms the 2003 hardback and ISBN 9780521823326.' AS note;
\ir merge_print_group.inc
