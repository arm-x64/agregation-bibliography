-- ============================================================
-- migrations/004_rename_imported_sources.sql
-- The four CSV files first imported under short names now live in
-- data/csv/ under names derived from their source URL (byte-identical
-- content, checked with SHA-256 by scripts/powershell/match_csv_to_batches.ps1).
-- This renames them in import_batch and in location.source_filename (the
-- loader joins the two), so re-importing them is never needed.
--
-- Safe to re-run. Run:
--   psql -d <db> -v ON_ERROR_STOP=1 -f sql/migrations/004_rename_imported_sources.sql
-- ============================================================

BEGIN;

CREATE TEMP TABLE renamed_source (
    old_name TEXT PRIMARY KEY,
    new_name TEXT NOT NULL
) ON COMMIT DROP;

INSERT INTO renamed_source VALUES
('agreg_maths_books.csv',                    'agreg-maths.fr__livres.csv'),
('agreg_skyhost_eu_bibliographie.csv',       'agreg.skyhost.eu__bibliographie.csv'),
('bibliographie_agregation_2026.csv',        'agreg.org__data__uploads__rapports__rapport_2026.csv'),
('bibliography_agregation_online_2026.csv',  'agreg.org__data__uploads__rapports__rapport_2026-online.csv');

UPDATE import_batch b
SET source_filename = r.new_name
FROM renamed_source r
WHERE b.source_filename = r.old_name;

UPDATE location l
SET source_filename = r.new_name
FROM renamed_source r
WHERE l.source_filename = r.old_name;

COMMIT;

SELECT b.source_filename, COUNT(r.import_row_id) AS rows
FROM import_batch b
LEFT JOIN import_row r USING (batch_id)
GROUP BY b.source_filename
ORDER BY b.source_filename;

SELECT name, kind, source_filename FROM location ORDER BY location_id;
