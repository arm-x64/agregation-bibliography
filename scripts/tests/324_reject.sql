-- Each case is a fresh transaction; failure must leave the baseline intact.
\set ON_ERROR_STOP on
BEGIN;
\if :edit323
 UPDATE public.dependency SET note='later decision' WHERE book_id=1030 AND prerequisite_id=2231;
\elif :edition
 UPDATE public.book_record SET edition_label='different edition' WHERE book_id=2993;
\elif :isbn
 UPDATE public.book_record SET isbn=NULL WHERE book_id=1105;
\elif :conflict
 INSERT INTO public.dependency VALUES (526,2037,'RECOMMENDED','existing opinion');
\elif :disabled
 ALTER TABLE public.dependency DISABLE TRIGGER trg_prevent_dependency_cycles;
\else
 -- Cycle only upon adding 324, spanning 321 and 324.
 INSERT INTO public.dependency VALUES (1693,526,'RECOMMENDED',NULL);
\endif
\ir ../../sql/data/324_apply.inc
ROLLBACK;
