\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=1300;
 \set undo383metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782100496143 (normalized stem).
 UPDATE public.book_record SET isbn='210049614X' WHERE book_id=3;
 \set undo383metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=1300;
 \set undo383metadata true
\endif
\ir ../../sql/data/383_metadata.inc
ROLLBACK;
