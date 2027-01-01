\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=46;
 \set undo335subjects false
\else
 UPDATE public.book_record SET subject='[test]' WHERE book_id=46;
 \set undo335subjects true
\endif
\ir ../../sql/data/335_subjects.inc
ROLLBACK;
