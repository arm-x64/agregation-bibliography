\set ON_ERROR_STOP on
\set undo432metadata false
BEGIN;
\ir 432_metadata.inc
ROLLBACK;
