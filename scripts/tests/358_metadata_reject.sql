\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=1087;
 \set undo358metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782807360822 (normalized stem).
 UPDATE public.book_record SET isbn='2807360823' WHERE book_id=3;
 \set undo358metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=1087;
 \set undo358metadata true
\endif
\ir ../../sql/data/358_metadata.inc
ROLLBACK;
