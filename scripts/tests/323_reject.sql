-- Run each case in a fresh psql process. Failure must roll back the fixture too.
\set ON_ERROR_STOP on
BEGIN;
\if :edit321
 UPDATE public.dependency SET note = 'later decision' WHERE book_id = 453 AND prerequisite_id = 1693;
\elif :edition
 UPDATE public.book_record SET edition_label = 'Anniversary edition' WHERE book_id = 2220;
\elif :isbn
 UPDATE public.book_record SET isbn = NULL WHERE book_id = 1695;
\elif :conflict
 INSERT INTO public.dependency VALUES (1030,2231,'ESSENTIAL','existing opinion');
\elif :disabled
 ALTER TABLE public.dependency DISABLE TRIGGER trg_prevent_dependency_cycles;
\else
 -- No cycle until 323 connects 529 to 2231 via 1695.
 INSERT INTO public.dependency VALUES (529,3097,'RECOMMENDED',NULL), (1693,2231,'ESSENTIAL',NULL);
\endif
\ir ../../sql/data/323_apply.inc
ROLLBACK;
