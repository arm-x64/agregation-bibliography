-- Each fixture and the real migration body run together, without a commit.
\set ON_ERROR_STOP on
BEGIN;
\if :wrong_edition
 UPDATE public.book_record SET isbn = NULL WHERE book_id = 1349;
\else
 INSERT INTO public.dependency VALUES (1693, 1629, 'RECOMMENDED', 'pre-existing path');
\endif
\ir ../../sql/data/321_apply.inc
ROLLBACK;
