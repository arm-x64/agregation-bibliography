\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=2199;
 \set undo379metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782842251673 (normalized stem).
 UPDATE public.book_record SET isbn='2842251679' WHERE book_id=3;
 \set undo379metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=2199;
 \set undo379metadata true
\endif
\ir ../../sql/data/379_metadata.inc
ROLLBACK;
