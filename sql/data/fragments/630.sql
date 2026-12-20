-- 2026 jury report p166. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 630 AS fragment, 3015 AS dest, 163 AS line, 162 AS neighbor, 1 AS qty,
 'McKEAN H.P. Academic Press' AS spill, 'DYM H.' AS credit, 'Fourier Series and Integrals' AS title;
\ir repair.inc

\ir check.inc
