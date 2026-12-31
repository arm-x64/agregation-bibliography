-- Simulate later decisions in the independent replay only.
\set ON_ERROR_STOP on
\if :missing
 DELETE FROM public.dependency WHERE book_id = 1030 AND prerequisite_id = 2231;
\else
 UPDATE public.dependency SET note = 'later decision' WHERE book_id = 1030 AND prerequisite_id = 2231;
\endif
