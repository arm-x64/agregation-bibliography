CREATE TEMP TABLE print_group ON COMMIT DROP AS
SELECT 569 AS keep_id, ARRAY[2616] AS retired_ids,
       'exercicesdemathématiquespourlagrégationanalyse1secondeéditionrevueetcorrigée' AS title_key, ARRAY['Masson'] AS publishers,
       'Antoine CHAMBERT-LOIR; Stéfane FERMIGIER; Vincent MAILLOT' AS credit, ARRAY[177,341,608] AS author_ids,
       NULL::int AS old_year, NULL::text AS old_isbn,
       2 AS citations, 569 AS holder, 5 AS copies,
       NULL::text AS new_title, '2e édition revue et corrigée'::text AS new_edition,
       1997::int AS new_year, '9782225855160'::text AS new_isbn,
       'Both sources name Analyse 1, revised and corrected second edition. BnF confirms Masson 1997 and ISBN-10 2225855161.' AS reason,
       'Duplicate 2616 merged: Analyse 1, revised and corrected second edition. BnF confirms Masson 1997 and ISBN-10 2225855161.' AS note;
\ir merge_print_group.inc
