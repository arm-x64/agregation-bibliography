\set ON_ERROR_STOP on
\set undo400metadata false
BEGIN;
\ir 400_metadata.inc
ROLLBACK;
