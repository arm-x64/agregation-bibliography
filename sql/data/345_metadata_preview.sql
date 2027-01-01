\set ON_ERROR_STOP on
\set undo345metadata false
BEGIN;
\ir 345_metadata.inc
ROLLBACK;
