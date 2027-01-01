\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=20;
 \set undo338metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782759806164.
 UPDATE public.book_record SET isbn='2-7598-0616-2' WHERE book_id=3;
 \set undo338metadata false
\else
 UPDATE public.book_record SET publication_year=2012 WHERE book_id=1075;
 \set undo338metadata true
\endif
\ir ../../sql/data/338_metadata.inc
ROLLBACK;
