\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=1162;
\set undo386metadata false
\ir ../../sql/data/386_metadata.inc
ROLLBACK;
