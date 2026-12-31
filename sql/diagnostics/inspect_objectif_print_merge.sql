\set merge_inspect_ids '1445,1000'
\set merge_inspect_extra ' OR regexp_replace(coalesce(b.isbn,\'\'),\'[^0-9X]\',\'\',\'g\') IN (\'2914010923\',\'9782914010927\')'
\set merge_inspect_left '1445'
\set merge_inspect_right '1000'
\ir inspect_merge_books.inc
