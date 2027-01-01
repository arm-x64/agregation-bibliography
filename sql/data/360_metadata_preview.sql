\set ON_ERROR_STOP on
\set undo360metadata false
BEGIN;
\ir 360_metadata.inc
ROLLBACK;
