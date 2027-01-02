\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=1074;
\set undo408metadata false
\ir ../../sql/data/408_metadata.inc
ROLLBACK;
