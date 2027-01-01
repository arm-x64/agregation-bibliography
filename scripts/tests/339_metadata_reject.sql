\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=608;
 \set undo339metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9780387984063 (normalized stem).
 UPDATE public.book_record SET isbn='0-387-98406-2' WHERE book_id=3;
 \set undo339metadata false
\else
 UPDATE public.book_record SET publication_year=1999 WHERE book_id=608;
 \set undo339metadata true
\endif
\ir ../../sql/data/339_metadata.inc
ROLLBACK;
