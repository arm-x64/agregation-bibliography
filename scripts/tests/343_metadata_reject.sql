\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=984;
 \set undo343metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9781784062316 (normalized stem).
 UPDATE public.book_record SET isbn='1784062316' WHERE book_id=3;
 \set undo343metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=984;
 \set undo343metadata true
\endif
\ir ../../sql/data/343_metadata.inc
ROLLBACK;
