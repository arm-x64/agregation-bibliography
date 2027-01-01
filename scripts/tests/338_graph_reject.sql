\set ON_ERROR_STOP on
BEGIN;
\if :undo_edited
 UPDATE public.dependency SET note='test only' WHERE book_id=670 AND prerequisite_id=1349;
 \ir ../../sql/data/338_undo.inc
\elif :undo_missing
 DELETE FROM public.dependency WHERE book_id=670 AND prerequisite_id=1349;
 \ir ../../sql/data/338_undo.inc
\elif :old_note
 UPDATE public.dependency SET note='test only' WHERE book_id=1075 AND prerequisite_id=1078;
 \ir ../../sql/data/338_apply.inc
\elif :identity
 UPDATE public.book_record SET isbn=NULL WHERE book_id=557;
 \ir ../../sql/data/338_apply.inc
\endif
ROLLBACK;
