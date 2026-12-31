\set merge_inspect_ids '485,2563'
\set merge_inspect_extra ' OR regexp_replace(coalesce(b.isbn,\'\'),\'[^0-9X]\',\'\',\'g\') IN (\'9782701121307\',\'9782701121307\')'
\set merge_inspect_left '1373'
\set merge_inspect_right '2879'
\ir inspect_merge_citations.inc
