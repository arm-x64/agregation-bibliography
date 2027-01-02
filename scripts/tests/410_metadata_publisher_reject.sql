\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=789;
\set undo410metadata false
\ir ../../sql/data/410_metadata.inc
ROLLBACK;
