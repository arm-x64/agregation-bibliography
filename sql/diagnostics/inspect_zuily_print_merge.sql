\set merge_inspect_ids '1027,1089'
\set merge_inspect_extra ' OR regexp_replace(coalesce(b.isbn,\'\'),\'[^0-9X]\',\'\',\'g\') IN (\'2100811800\',\'9782100811809\',\'9782100817085\')'
\set merge_inspect_left '1027'
\set merge_inspect_right '1089'
\ir inspect_merge_books.inc
