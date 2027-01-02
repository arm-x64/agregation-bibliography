\set ON_ERROR_STOP on
\set undo384metadata false
BEGIN;
\ir 384_metadata.inc
ROLLBACK;
