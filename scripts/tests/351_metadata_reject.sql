\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=906;
 \set undo351metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9780471117094 (normalized stem).
 UPDATE public.book_record SET isbn='0471117099' WHERE book_id=3;
 \set undo351metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=906;
 \set undo351metadata true
\endif
\ir ../../sql/data/351_metadata.inc
ROLLBACK;
