\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=740;
 \set undo349metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9780201896848 (normalized stem).
 UPDATE public.book_record SET isbn='0201896842' WHERE book_id=3;
 \set undo349metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=740;
 \set undo349metadata true
\endif
\ir ../../sql/data/349_metadata.inc
ROLLBACK;
