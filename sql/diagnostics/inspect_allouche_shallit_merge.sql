\set merge_inspect_ids '452,2535'
\set merge_inspect_extra ' OR regexp_replace(coalesce(b.isbn,\'\'),\'[^0-9X]\',\'\',\'g\') IN (\'9780521823326\',\'9780521823326\')'
\set merge_inspect_left '1373'
\set merge_inspect_right '2879'
\ir inspect_merge_citations.inc
