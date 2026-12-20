-- 2026 jury report p173. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 744 AS fragment, 1053 AS dest, 256 AS line, 255 AS neighbor, 2 AS qty,
 'Cambridge' AS spill, 'KÖRNER T.W.' AS credit, 'Fourier analysis' AS title;
\ir repair.inc

\ir check.inc
