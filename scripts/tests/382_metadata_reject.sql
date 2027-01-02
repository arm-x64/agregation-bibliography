\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=1306;
 \set undo382metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782711722327 (normalized stem).
 UPDATE public.book_record SET isbn='2711722325' WHERE book_id=3;
 \set undo382metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=1306;
 \set undo382metadata true
\endif
\ir ../../sql/data/382_metadata.inc
ROLLBACK;
