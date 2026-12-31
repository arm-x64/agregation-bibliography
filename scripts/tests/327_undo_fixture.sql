-- Only in the disposable cluster, after the clean round trip.
\set ON_ERROR_STOP on
\if :missing
 DELETE FROM public.dependency WHERE book_id=3207 AND prerequisite_id=3205;
\else
 UPDATE public.dependency SET note='later decision' WHERE book_id=3207 AND prerequisite_id=3205;
\endif
