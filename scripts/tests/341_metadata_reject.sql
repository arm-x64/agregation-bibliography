\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=498;
 \set undo341metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782100044320 (normalized stem).
 UPDATE public.book_record SET isbn='2-10-004432-X' WHERE book_id=3;
 \set undo341metadata false
\else
 UPDATE public.book_record SET edition_label='conflicting label' WHERE book_id=895;
 \set undo341metadata true
\endif
\ir ../../sql/data/341_metadata.inc
ROLLBACK;
