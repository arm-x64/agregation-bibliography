-- Simulate later decisions in the independent replay only.
\set ON_ERROR_STOP on
\if :missing
 DELETE FROM public.dependency WHERE book_id=2993 AND prerequisite_id=1105;
\else
 UPDATE public.dependency SET note='later decision' WHERE book_id=2993 AND prerequisite_id=1105;
\endif
