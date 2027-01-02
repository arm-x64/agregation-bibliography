\set ON_ERROR_STOP on
\set undo401metadata false
BEGIN;
\ir 401_metadata.inc
ROLLBACK;
