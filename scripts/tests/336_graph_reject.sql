\set ON_ERROR_STOP on
BEGIN;
\if :undo_edited
 UPDATE public.dependency SET note='test only' WHERE book_id=780 AND prerequisite_id=2221;
 \ir ../../sql/data/336_undo.inc
\elif :undo_missing
 DELETE FROM public.dependency WHERE book_id=780 AND prerequisite_id=2221;
 \ir ../../sql/data/336_undo.inc
\elif :old_note
 UPDATE public.dependency SET note='test only' WHERE book_id=3214 AND prerequisite_id=1077;
 \ir ../../sql/data/336_apply.inc
\elif :identity
 UPDATE public.book_record SET isbn=NULL WHERE book_id=585;
 \ir ../../sql/data/336_apply.inc
\endif
ROLLBACK;
