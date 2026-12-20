-- 2026 jury report p171. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 712 AS fragment, 1051 AS dest, 228 AS line, 227 AS neighbor, 3 AS qty,
 'Cujas' AS spill, 'HAMMAD P.' AS credit, 'Cours de probabilités' AS title;
\ir repair.inc

\ir check.inc
