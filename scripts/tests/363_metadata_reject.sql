\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=400;
 \set undo363metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782842252465 (normalized stem).
 UPDATE public.book_record SET isbn='2842252462' WHERE book_id=3;
 \set undo363metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=400;
 \set undo363metadata true
\endif
\ir ../../sql/data/363_metadata.inc
ROLLBACK;
