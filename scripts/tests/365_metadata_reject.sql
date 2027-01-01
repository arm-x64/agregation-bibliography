\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=2983;
 \set undo365metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782842250904 (normalized stem).
 UPDATE public.book_record SET isbn='2842250907' WHERE book_id=3;
 \set undo365metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=2983;
 \set undo365metadata true
\endif
\ir ../../sql/data/365_metadata.inc
ROLLBACK;
