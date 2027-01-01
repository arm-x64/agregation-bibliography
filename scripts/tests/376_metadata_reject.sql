\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=263;
 \set undo376metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9781523266319 (normalized stem).
 UPDATE public.book_record SET isbn='1523266317' WHERE book_id=3;
 \set undo376metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=263;
 \set undo376metadata true
\endif
\ir ../../sql/data/376_metadata.inc
ROLLBACK;
