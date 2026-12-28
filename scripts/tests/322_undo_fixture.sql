-- Only in the disposable test cluster, after applying both steps.
\set ON_ERROR_STOP on
UPDATE public.dependency SET note = 'later editorial decision'
WHERE book_id = 3097 AND prerequisite_id = 453;
