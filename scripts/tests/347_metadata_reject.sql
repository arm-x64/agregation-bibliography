\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=2679;
 \set undo347metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782916352008 (normalized stem).
 UPDATE public.book_record SET isbn='2916352007' WHERE book_id=3;
 \set undo347metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=2679;
 \set undo347metadata true
\endif
\ir ../../sql/data/347_metadata.inc
ROLLBACK;
