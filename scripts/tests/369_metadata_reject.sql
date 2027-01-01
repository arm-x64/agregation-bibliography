\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=1823;
 \set undo369metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782311003505 (normalized stem).
 UPDATE public.book_record SET isbn='231100350X' WHERE book_id=3;
 \set undo369metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=1823;
 \set undo369metadata true
\endif
\ir ../../sql/data/369_metadata.inc
ROLLBACK;
