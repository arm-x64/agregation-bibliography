-- Each fixture is rolled back with the failing transaction by psql on exit.
\set ON_ERROR_STOP on
BEGIN;
\if :wrong_edition
 UPDATE public.book_record SET edition_label = '3e édition' WHERE book_id = 756;
\elif :wrong_isbn
 UPDATE public.book_record SET isbn = NULL WHERE book_id = 3097;
\elif :conflict
 INSERT INTO public.dependency VALUES (3097, 453, 'RECOMMENDED', 'existing opinion');
\else
 -- 1693 -> 3097 closes a cycle only when both 3097 -> 453 and 453 -> 1693 exist.
 INSERT INTO public.dependency VALUES (1693, 3097, 'RECOMMENDED', 'existing path');
\endif
\ir ../../sql/data/322_apply.inc
ROLLBACK;
