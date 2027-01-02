\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=2224;
 \set undo381metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782705664251 (normalized stem).
 UPDATE public.book_record SET isbn='2705664254' WHERE book_id=3;
 \set undo381metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=2224;
 \set undo381metadata true
\endif
\ir ../../sql/data/381_metadata.inc
ROLLBACK;
