CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 928 AS keep_id, ARRAY[2906] AS retired_ids,
       'calculdesprobabilitésetintroductionauxprocessusaléatoires' AS title_key, ARRAY['Masson'] AS publishers,
       'Albert TORTRAT' AS credit, ARRAY[945] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 928 AS holder, 1 AS copies,
       NULL::text AS new_title, NULL::text AS new_edition,
       1971::int AS new_year, NULL::text AS new_isbn,
       'Printed Masson edition, 1971, according to university library catalogues; confirmed by the Guelma university catalogue.' AS reason,
       'Duplicate 2906 merged. University library catalogues identify the Masson print edition as 1971. No ISBN assigned.' AS note;
\ir merge_print_group.inc
