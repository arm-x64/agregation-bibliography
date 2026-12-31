-- One change per private copy of the migrated database.
\set ON_ERROR_STOP on
\if :missing
 DELETE FROM public.dependency WHERE book_id=3212 AND prerequisite_id=3211;
\elif :kind
 UPDATE public.dependency SET kind='ESSENTIAL' WHERE book_id=3212 AND prerequisite_id=3211;
\else
 UPDATE public.dependency SET note='later decision' WHERE book_id=3212 AND prerequisite_id=3211;
\endif
