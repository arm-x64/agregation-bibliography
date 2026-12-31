-- Every invocation must abort before ROLLBACK and leave the baseline intact.
\set ON_ERROR_STOP on
BEGIN;
\if :prior
 UPDATE public.dependency SET note='later decision' WHERE book_id=1105 AND prerequisite_id=1693;
\elif :edition
 UPDATE public.book_record SET edition_label='different edition' WHERE book_id=756;
\elif :isbn
 UPDATE public.book_record SET isbn=NULL WHERE book_id=1105;
\elif :conflict
 INSERT INTO public.dependency VALUES (2993,1105,'ESSENTIAL','existing opinion');
\elif :disabled
 ALTER TABLE public.dependency DISABLE TRIGGER trg_prevent_dependency_cycles;
\else
 INSERT INTO public.dependency VALUES (756,2993,'RECOMMENDED',NULL);
\endif
\ir ../../sql/data/325_apply.inc
ROLLBACK;
