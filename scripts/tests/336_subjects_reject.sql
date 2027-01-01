\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=3;
 \set undo336subjects false
\else
 UPDATE public.book_record SET subject='[test]' WHERE book_id=3;
 \set undo336subjects true
\endif
\ir ../../sql/data/336_subjects.inc
ROLLBACK;
