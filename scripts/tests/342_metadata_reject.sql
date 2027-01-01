\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=848;
 \set undo342metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9783540407140 (normalized stem).
 UPDATE public.book_record SET isbn='3-540-40714-6' WHERE book_id=3;
 \set undo342metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=848;
 \set undo342metadata true
\endif
\ir ../../sql/data/342_metadata.inc
ROLLBACK;
