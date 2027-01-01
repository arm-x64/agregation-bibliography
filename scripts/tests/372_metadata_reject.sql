\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=971;
 \set undo372metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782100744763 (normalized stem).
 UPDATE public.book_record SET isbn='2100744763' WHERE book_id=3;
 \set undo372metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=971;
 \set undo372metadata true
\endif
\ir ../../sql/data/372_metadata.inc
ROLLBACK;
