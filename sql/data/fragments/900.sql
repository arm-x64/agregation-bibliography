-- 2026 jury report p183. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 900 AS fragment, 1067 AS dest, 392 AS line, 391 AS neighbor, 3 AS qty,
 'Hermann' AS spill, 'SAMUEL P.' AS credit, 'Théorie algébrique des nombres' AS title;
\ir repair.inc

\ir check.inc
