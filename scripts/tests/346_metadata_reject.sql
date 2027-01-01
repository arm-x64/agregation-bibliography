\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=2566;
 \set undo346metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782130474982 (normalized stem).
 UPDATE public.book_record SET isbn='2130474985' WHERE book_id=3;
 \set undo346metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=2566;
 \set undo346metadata true
\endif
\ir ../../sql/data/346_metadata.inc
ROLLBACK;
