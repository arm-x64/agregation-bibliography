\set ON_ERROR_STOP on
BEGIN;
\if :undo_edited
 UPDATE public.dependency SET note='test only' WHERE book_id=738 AND prerequisite_id=1481;
 \ir ../../sql/data/332_undo.inc
\elif :undo_missing
 DELETE FROM public.dependency WHERE book_id=738 AND prerequisite_id=1481;
 \ir ../../sql/data/332_undo.inc
\elif :old_note
 UPDATE public.dependency SET note='test only' WHERE book_id=3212 AND prerequisite_id=3211;
 \ir ../../sql/data/332_apply.inc
\elif :identity
 UPDATE public.book_record SET isbn=NULL WHERE book_id=738;
 \ir ../../sql/data/332_apply.inc
\endif
ROLLBACK;
