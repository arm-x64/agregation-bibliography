\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=3156;
 \set undo360metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9780201853933 (normalized stem).
 UPDATE public.book_record SET isbn='0201853930' WHERE book_id=3;
 \set undo360metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=3156;
 \set undo360metadata true
\endif
\ir ../../sql/data/360_metadata.inc
ROLLBACK;
