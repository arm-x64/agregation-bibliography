\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=920;
\set undo390metadata false
\ir ../../sql/data/390_metadata.inc
ROLLBACK;
