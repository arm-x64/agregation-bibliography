\set ON_ERROR_STOP on
BEGIN;
\if :identity
 UPDATE public.book_record SET title=title||' [test]' WHERE book_id=1185;
 \set undo340metadata false
\elif :collision
 -- ISBN-10 equivalent of newly proposed 9782100039227 (normalized stem).
 UPDATE public.book_record SET isbn='2-10-003922-9' WHERE book_id=3;
 \set undo340metadata false
\else
 UPDATE public.book_record SET edition_label='conflicting label' WHERE book_id=832;
 \set undo340metadata true
\endif
\ir ../../sql/data/340_metadata.inc
ROLLBACK;
