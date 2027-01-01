\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=54;
 \set undo333subjects false
\else
 UPDATE public.book_record SET subject='[test]' WHERE book_id=54;
 \set undo333subjects true
\endif
\ir ../../sql/data/333_subjects.inc
ROLLBACK;
