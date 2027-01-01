\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=594;
 \set undo350metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9780471434191 (normalized stem).
 UPDATE public.book_record SET isbn='0471434191' WHERE book_id=3;
 \set undo350metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=594;
 \set undo350metadata true
\endif
\ir ../../sql/data/350_metadata.inc
ROLLBACK;
