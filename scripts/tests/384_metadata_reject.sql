\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=1162;
 \set undo384metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9783540314219 (normalized stem).
 UPDATE public.book_record SET isbn='3540314210' WHERE book_id=3;
 \set undo384metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=1162;
 \set undo384metadata true
\endif
\ir ../../sql/data/384_metadata.inc
ROLLBACK;
