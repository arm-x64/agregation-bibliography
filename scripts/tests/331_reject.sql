\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=455;
 \set undo331 false
\else
 UPDATE public.book_record SET subject='[test]' WHERE book_id=455;
 \set undo331 true
\endif
\ir ../../sql/data/331_subjects.inc
ROLLBACK;
