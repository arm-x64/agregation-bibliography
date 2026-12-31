-- Only for the private test cluster. The transaction must fail and roll back.
\set ON_ERROR_STOP on
BEGIN;
\if :prior
 UPDATE public.dependency SET note='edited' WHERE book_id=3210 AND prerequisite_id=1096;
\elif :edition
 UPDATE public.book_record SET edition_label='other edition' WHERE book_id=3213;
\elif :reserve
 UPDATE public.book_record SET notes=NULL WHERE book_id=3214;
\elif :source
 DELETE FROM public.book_source WHERE book_id=3214;
\elif :credit
 DELETE FROM public.book_author WHERE book_id=3212 AND position=3;
\elif :old
 UPDATE public.book_record SET isbn=NULL WHERE book_id=1096;
\elif :disabled
 ALTER TABLE public.dependency DISABLE TRIGGER trg_prevent_dependency_cycles;
\elif :extra
 INSERT INTO public.dependency VALUES (3214,3213,'RECOMMENDED',NULL);
\endif
\ir ../../sql/data/330_apply.inc
ROLLBACK;
