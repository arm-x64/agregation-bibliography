\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=1993;
 \set undo359metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782807315624 (normalized stem).
 UPDATE public.book_record SET isbn='2807315623' WHERE book_id=3;
 \set undo359metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=1993;
 \set undo359metadata true
\endif
\ir ../../sql/data/359_metadata.inc
ROLLBACK;
