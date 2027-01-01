\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=2268;
 \set undo356metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782729819408 (normalized stem).
 UPDATE public.book_record SET isbn='2729819401' WHERE book_id=3;
 \set undo356metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=2268;
 \set undo356metadata true
\endif
\ir ../../sql/data/356_metadata.inc
ROLLBACK;
