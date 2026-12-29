\set merge_inspect_ids '449,1479,2534'
\set merge_inspect_extra ' OR regexp_replace(coalesce(b.isbn,\'\'),\'[^0-9X]\',\'\',\'g\') IN (\'none\',\'none\')'
\set merge_inspect_left '1373'
\set merge_inspect_right '2879'
\ir inspect_merge_citations.inc
