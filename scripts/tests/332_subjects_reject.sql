\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=5;
 \set undo332subjects false
\else
 UPDATE public.book_record SET subject='[test]' WHERE book_id=5;
 \set undo332subjects true
\endif
\ir ../../sql/data/332_subjects.inc
ROLLBACK;
