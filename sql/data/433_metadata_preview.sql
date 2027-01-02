\set ON_ERROR_STOP on
\set undo433metadata false
BEGIN;
\ir 433_metadata.inc
ROLLBACK;
