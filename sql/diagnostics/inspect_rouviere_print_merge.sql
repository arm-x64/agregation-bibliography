\set merge_inspect_ids '1023,1104'
\set merge_inspect_extra ' OR regexp_replace(coalesce(b.isbn,\'\'),\'[^0-9X]\',\'\',\'g\') IN (\'2842251865\',\'9782842251864\')'
\set merge_inspect_left '1023'
\set merge_inspect_right '1104'
\ir inspect_merge_books.inc
