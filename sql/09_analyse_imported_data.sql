-- 10_inspect_import_columns.sql
-- List every distinct column name found in imported CSV records.

SELECT
    b.source_filename,
    column_name,
    COUNT(*) AS rows_containing_column
FROM import_batch b
JOIN import_row r
    ON r.batch_id = b.batch_id
CROSS JOIN LATERAL jsonb_object_keys(r.raw_data) AS column_name
WHERE b.batch_status = 'IMPORTED'
GROUP BY
    b.source_filename,
    column_name
ORDER BY
    b.source_filename,
    column_name;