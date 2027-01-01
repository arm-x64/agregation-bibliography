\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=3167;
 \set undo370metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782225850172 (normalized stem).
 UPDATE public.book_record SET isbn='2225850178' WHERE book_id=3;
 \set undo370metadata false
\else
 UPDATE public.book_record SET publication_year=COALESCE(publication_year,2004)+1 WHERE book_id=3167;
 \set undo370metadata true
\endif
\ir ../../sql/data/370_metadata.inc
ROLLBACK;
