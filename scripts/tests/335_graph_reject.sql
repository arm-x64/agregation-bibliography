\set ON_ERROR_STOP on
BEGIN;
\if :undo_edited
 UPDATE public.dependency SET note='test only' WHERE book_id=3214 AND prerequisite_id=1077;
 \ir ../../sql/data/335_undo.inc
\elif :undo_missing
 DELETE FROM public.dependency WHERE book_id=3214 AND prerequisite_id=1077;
 \ir ../../sql/data/335_undo.inc
\elif :old_note
 UPDATE public.dependency SET note='test only' WHERE book_id=3157 AND prerequisite_id=1067;
 \ir ../../sql/data/335_apply.inc
\elif :identity
 UPDATE public.book_record SET isbn=NULL WHERE book_id=1018;
 \ir ../../sql/data/335_apply.inc
\endif
ROLLBACK;
