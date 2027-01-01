\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=133;
 \set undo375metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782287597015 (normalized stem).
 UPDATE public.book_record SET isbn='2287597018' WHERE book_id=3;
 \set undo375metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=133;
 \set undo375metadata true
\endif
\ir ../../sql/data/375_metadata.inc
ROLLBACK;
