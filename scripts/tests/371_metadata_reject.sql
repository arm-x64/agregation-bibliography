\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=228;
 \set undo371metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782200210632 (normalized stem).
 UPDATE public.book_record SET isbn='2200210639' WHERE book_id=3;
 \set undo371metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=228;
 \set undo371metadata true
\endif
\ir ../../sql/data/371_metadata.inc
ROLLBACK;
