\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=119;
\set undo398metadata false
\ir ../../sql/data/398_metadata.inc
ROLLBACK;
