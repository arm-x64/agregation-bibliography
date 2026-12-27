CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 815 AS keep_id, ARRAY[2822] AS retired_ids,
       'exercicescorrigésdemathématiquesspécialesanalysesuitesetsériesdefonctions' AS title_key, ARRAY['Ellipses'] AS publishers,
       'Jacques MOISAN; André VERNOTTE; Nicolas TOSEL' AS credit, ARRAY[661,965,946] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 815 AS holder, 2 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1992::int AS new_year, '9782729892937'::text AS new_isbn,
       'Printed Ellipses edition, 1992, according to university library catalogues; ISBN 9782729892937 verified in Ellipses.' AS reason,
       'Duplicate 2822 merged. University library catalogues identify the Ellipses print edition as 1992. Ellipses confirms ISBN 9782729892937.' AS note;
\ir merge_print_group.inc
