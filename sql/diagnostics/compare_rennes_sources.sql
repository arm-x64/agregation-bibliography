-- Compare two restores without exporting raw source or inventory records.
-- Exclude processing notes and status, which change during review.
SELECT 'raw imports' AS dataset, count(*) AS rows,
       encode(sha256(convert_to(string_agg(
           jsonb_build_array(import_row_id, batch_id, source_row_number, raw_data)::text,
           E'\n' ORDER BY import_row_id), 'UTF8')), 'hex') AS sha256
FROM import_row
UNION ALL
SELECT 'holdings', count(*),
       encode(sha256(convert_to(string_agg(to_jsonb(a)::text,
           E'\n' ORDER BY book_id, location_id), 'UTF8')), 'hex')
FROM book_availability a
ORDER BY dataset;
