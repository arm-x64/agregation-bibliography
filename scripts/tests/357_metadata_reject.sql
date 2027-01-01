\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=2948;
 \set undo357metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782729825676 (normalized stem).
 UPDATE public.book_record SET isbn='2729825673' WHERE book_id=3;
 \set undo357metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=2948;
 \set undo357metadata true
\endif
\ir ../../sql/data/357_metadata.inc
ROLLBACK;
