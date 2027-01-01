\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=9;
 \set undo334subjects false
\else
 UPDATE public.book_record SET subject='[test]' WHERE book_id=9;
 \set undo334subjects true
\endif
\ir ../../sql/data/334_subjects.inc
ROLLBACK;
