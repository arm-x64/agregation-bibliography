\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=2753;
 \set undo348metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9780486633312 (normalized stem).
 UPDATE public.book_record SET isbn='0486633314' WHERE book_id=3;
 \set undo348metadata false
\else
 UPDATE public.book_record SET publication_year=2005 WHERE book_id=2753;
 \set undo348metadata true
\endif
\ir ../../sql/data/348_metadata.inc
ROLLBACK;
