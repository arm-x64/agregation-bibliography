\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=119;
 \set undo398metadata false
\elif :collision
 -- ISBN-10 equivalent of newly assigned 9782903594121 (normalized stem).
 UPDATE public.book_record SET isbn='2903594120' WHERE book_id=3;
 \set undo398metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=119;
 \set undo398metadata true
\endif
\ir ../../sql/data/398_metadata.inc
ROLLBACK;
