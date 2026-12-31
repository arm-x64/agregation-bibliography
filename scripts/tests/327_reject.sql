-- Run each scenario in a fresh session. The failing transaction must leave no changes.
\set ON_ERROR_STOP on
BEGIN;
\if :prior
 UPDATE public.dependency SET note='edited' WHERE book_id=2993 AND prerequisite_id=1105;
\elif :edition
 UPDATE public.book_record SET edition_label='other edition' WHERE book_id=3207;
\elif :isbn
 UPDATE public.book_record SET isbn=NULL WHERE book_id=3210;
\elif :source
 DELETE FROM public.book_source WHERE book_id=3206;
\elif :conflict
 INSERT INTO public.dependency VALUES (3207,3205,'ESSENTIAL','existing decision');
\elif :disabled
 ALTER TABLE public.dependency DISABLE TRIGGER trg_prevent_dependency_cycles;
\elif :cycle
 INSERT INTO public.dependency VALUES (3205,3209,'RECOMMENDED',NULL);
\else
 \quit
\endif
\ir ../../sql/data/327_apply.inc
ROLLBACK;
