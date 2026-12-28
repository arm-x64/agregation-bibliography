CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 814 AS keep_id, ARRAY[2821] AS retired_ids,
       'exercicescorrigésdemathématiquesspécialesanalysetopologieetséries' AS title_key, ARRAY['Ellipses'] AS publishers,
       'Jacques MOISAN; André VERNOTTE' AS credit, ARRAY[661,965] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 814 AS holder, 3 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1991::int AS new_year, NULL::text AS new_isbn,
       'Printed Ellipses edition, 1991, according to university library catalogues; confirmed by the university catalogue; the 1992 Suites et séries de fonctions volume is distinct.' AS reason,
       'Duplicate 2821 merged. University library catalogues identify the Ellipses print edition as 1991. No ISBN assigned.' AS note;
\ir merge_print_group.inc
