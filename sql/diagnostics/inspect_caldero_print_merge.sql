\set merge_inspect_ids '1002,1102'
\set merge_inspect_extra ' OR regexp_replace(coalesce(b.isbn,\'\'),\'[^0-9X]\',\'\',\'g\') IN (\'2916352619\',\'9782916352619\')'
\set merge_inspect_left '1002'
\set merge_inspect_right '1102'
\ir inspect_merge_books.inc
