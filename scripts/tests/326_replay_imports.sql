-- Compare independent runs without masking any timestamps from the 325 archive.
BEGIN READ ONLY;
SET LOCAL TIME ZONE 'UTC';
SELECT CASE WHEN batch_id='ce024326-c386-43fb-b64d-13e54b804326'
            THEN to_jsonb(b)-'imported_at' ELSE to_jsonb(b) END
FROM public.import_batch b ORDER BY batch_id;
SELECT CASE WHEN batch_id='ce024326-c386-43fb-b64d-13e54b804326'
            THEN to_jsonb(r)-'created_at' ELSE to_jsonb(r) END
FROM public.import_row r ORDER BY import_row_id;
COMMIT;
