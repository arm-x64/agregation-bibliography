\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=2397;
 \set undo352metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782311002744 (normalized stem).
 UPDATE public.book_record SET isbn='2311002740' WHERE book_id=3;
 \set undo352metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=2397;
 \set undo352metadata true
\endif
\ir ../../sql/data/352_metadata.inc
ROLLBACK;
