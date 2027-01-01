\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=1149;
 \set undo366metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782705658557 (normalized stem).
 UPDATE public.book_record SET isbn='2705658556' WHERE book_id=3;
 \set undo366metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=1149;
 \set undo366metadata true
\endif
\ir ../../sql/data/366_metadata.inc
ROLLBACK;
