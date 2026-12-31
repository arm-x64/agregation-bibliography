\set ON_ERROR_STOP on
BEGIN;
\set undo328 off
\ir 328_subjects.inc
ROLLBACK;
\unset undo328
