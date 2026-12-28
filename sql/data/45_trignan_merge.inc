CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 930 AS keep_id, ARRAY[2907] AS retired_ids,
       'constructionsgéométriquesetcourbesremarquables' AS title_key, ARRAY['Vuibert'] AS publishers,
       'Jean TRIGNAN' AS credit, ARRAY[949] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 930 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       2004::int AS new_year, '9782711771240'::text AS new_isbn,
       'Printed Vuibert edition, 2004, according to university library catalogues; confirmed by Publimath and the university catalogue; exact title is already cited in a 2006 jury report.' AS reason,
       'Duplicate 2907 merged. University library catalogues identify the Vuibert print edition as 2004. Publimath confirms ISBN 9782711771240.' AS note;
\ir merge_print_group.inc
