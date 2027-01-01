\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=268;
 \set undo353metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782916352336 (normalized stem).
 UPDATE public.book_record SET isbn='2916352333' WHERE book_id=3;
 \set undo353metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=268;
 \set undo353metadata true
\endif
\ir ../../sql/data/353_metadata.inc
ROLLBACK;
