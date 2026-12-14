-- 13_validate_import_field_mapping.sql
-- Check that every imported source column has a mapping.

SELECT
    b.source_filename,
    keys.source_column,
    CASE
        WHEN m.mapping_id IS NULL THEN 'MISSING MAPPING'
        ELSE 'MAPPED'
    END AS mapping_status,
    m.target_table,
    m.target_column,
    m.transformation_rule,
    m.requires_review
FROM import_batch b
JOIN import_row r
    ON r.batch_id = b.batch_id
CROSS JOIN LATERAL (
    SELECT DISTINCT jsonb_object_keys(r.raw_data) AS source_column
) keys
LEFT JOIN import_field_mapping m
    ON m.source_filename = b.source_filename
    AND m.source_column = keys.source_column
WHERE b.batch_status = 'IMPORTED'
GROUP BY
    b.source_filename,
    keys.source_column,
    m.mapping_id,
    m.target_table,
    m.target_column,
    m.transformation_rule,
    m.requires_review
ORDER BY
    b.source_filename,
    keys.source_column;