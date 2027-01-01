\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=242;
 \set undo337subjects false
\else
 UPDATE public.book_record SET subject='[test]' WHERE book_id=242;
 \set undo337subjects true
\endif
\ir ../../sql/data/337_subjects.inc
ROLLBACK;
