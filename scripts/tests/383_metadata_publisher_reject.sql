\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=1300;
\set undo383metadata false
\ir ../../sql/data/383_metadata.inc
ROLLBACK;
