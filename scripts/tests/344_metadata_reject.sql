\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=1151;
 \set undo344metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782729886387 (normalized stem).
 UPDATE public.book_record SET isbn='2729886389' WHERE book_id=3;
 \set undo344metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=1151;
 \set undo344metadata true
\endif
\ir ../../sql/data/344_metadata.inc
ROLLBACK;
