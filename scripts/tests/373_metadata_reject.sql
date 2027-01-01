\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=1090;
 \set undo373metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782340097995 (normalized stem).
 UPDATE public.book_record SET isbn='2340097991' WHERE book_id=3;
 \set undo373metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=1090;
 \set undo373metadata true
\endif
\ir ../../sql/data/373_metadata.inc
ROLLBACK;
