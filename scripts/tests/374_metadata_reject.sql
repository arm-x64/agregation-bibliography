\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=200;
 \set undo374metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782841800100 (normalized stem).
 UPDATE public.book_record SET isbn='2841800105' WHERE book_id=3;
 \set undo374metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=200;
 \set undo374metadata true
\endif
\ir ../../sql/data/374_metadata.inc
ROLLBACK;
