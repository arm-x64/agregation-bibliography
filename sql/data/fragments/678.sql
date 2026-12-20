-- 2026 jury report p169. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 678 AS fragment, 1049 AS dest, 203 AS line, 202 AS neighbor, 1 AS qty,
 'GERHARD .J Cambridge University press' AS spill, 'GATHEN (von zur) J.' AS credit, 'Modern computer algebra' AS title;
\ir repair.inc

\ir check.inc
