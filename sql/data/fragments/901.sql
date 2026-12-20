-- 2026 jury report p183. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 901 AS fragment, 902 AS dest, 393 AS line, 394 AS neighbor, 1 AS qty,
 'PILIBOSSIAN Ph.' AS spill, 'SARMANT M.C.; MERLIER T.' AS credit, 'Analyse 1' AS title;
\ir repair.inc

\ir check.inc
