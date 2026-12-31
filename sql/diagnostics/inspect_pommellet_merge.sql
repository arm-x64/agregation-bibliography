\set merge_inspect_ids '847,1344,2850'
\set merge_inspect_extra ' OR regexp_replace(coalesce(b.isbn,\'\'),\'[^0-9X]\',\'\',\'g\') IN (\'2729894160\',\'9782729894160\')'
\set merge_inspect_left '1373'
\set merge_inspect_right '2879'
\ir inspect_merge_citations.inc
